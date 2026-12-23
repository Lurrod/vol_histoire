"""Génère backend/db_backup/zz_armement.sql depuis tools/lots/armement/.

Source unique des armes et des liaisons appareil-arme :
  armes-<catégorie>.json : liste d'armes
      name, name_en         : désignation (name_en null si identique)
      country               : code du pays concepteur, ou null
      maker, service_year, mass_kg, range_km, caliber_mm, fire_rate : ou null
      description {fr, en}  : une ligne, affichée sur la fiche de l'avion
      history {fr, en}      : texte de la page, ou null (l'arme n'a pas de page)
      sources [url, ...]    : obligatoires avec history
      note                  : divergences, choix faits (jamais publié)
  liaisons.json : {fiche: {arme: preuve}} ; une fiche absente n'a aucune arme.
  photos.json : {arme: {rev, credit, licence, source}}, écrit par scripts/weapon-photos.js
      (fichiers dans frontend/assets/weapons/, un jeu par arme nommé par son adresse)

Le SQL produit est rejouable : un second passage n'écrit rien.

Usage : python tools/lots/armement_build.py [--check]
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = Path(__file__).resolve().parent / 'armement'
BACKUP = ROOT / 'backend' / 'db_backup'
OUT = BACKUP / 'zz_armement.sql'
PHOTOS = ROOT / 'frontend' / 'assets' / 'weapons'
DECLINAISONS = ('.jpg', '.avif', '-640.avif', '-640.webp')

CATEGORIES = ('canon', 'mitrailleuse', 'air-air', 'air-sol', 'antinavire', 'antiradar', 'croisiere', 'bombe-guidee',
              'bombe', 'nucleaire', 'roquette', 'torpille', 'mine-grenade', 'autre')
# Colonnes écrites, avec leur type (indispensable aux colonnes toutes NULL).
COLS = {'name_en': 'text', 'description': 'text', 'description_en': 'text', 'category': 'text', 'maker': 'text',
        'service_year': 'smallint', 'mass_kg': 'numeric', 'range_km': 'numeric', 'caliber_mm': 'numeric',
        'fire_rate': 'integer', 'history': 'text', 'history_en': 'text', 'sources': 'text',
        'image_url': 'text', 'image_credit': 'text', 'image_licence': 'text', 'image_source': 'text',
        'image_width': 'smallint', 'image_height': 'smallint'}
BORNES = {'service_year': (1900, 2100), 'mass_kg': (0.05, 20000), 'range_km': (0.1, 15000),
          'caliber_mm': (5, 1200), 'fire_rate': (30, 12000)}
# Doublons de désignation à effacer des bases déjà installées.
DOUBLONS = ('AS-37 Martel', 'FFAR 70 mm')
MOTS = (45, 190)

HEADER = """-- zz_armement.sql — armes, pages armement et liaisons appareil-arme. FICHIER
-- GÉNÉRÉ par tools/lots/armement_build.py depuis tools/lots/armement/*.json : ne
-- pas éditer à la main.
--
-- Joué en dernier, APRÈS les fiches (ou les migrations 001 et 007). Source
-- unique des liaisons : celles qui n'y figurent pas sont supprimées. Rejouable :
-- un second passage n'écrit rien.
"""


def q(value) -> str:
    if value is None or value == '':
        return 'NULL'
    return str(value) if isinstance(value, (int, float)) else "'" + str(value).replace("'", "''") + "'"


def slug(name: str) -> str:
    import unicodedata
    plain = unicodedata.normalize('NFD', name).encode('ascii', 'ignore').decode().lower()
    return re.sub(r'[^a-z0-9]+', '-', plain).strip('-')


def charger() -> tuple[list[dict], dict]:
    armes = []
    for path in sorted(SRC.glob('armes-*.json')):
        categorie = path.stem.removeprefix('armes-')
        armes += [{**a, 'category': categorie} for a in json.loads(path.read_text(encoding='utf-8'))]
    photos = json.loads((SRC / 'photos.json').read_text(encoding='utf-8'))
    inconnues = set(photos) - {a['name'] for a in armes if a.get('history')}
    if inconnues:
        raise SystemExit(f"photos.json : arme sans page {sorted(inconnues)}")
    armes = [{**a, 'photo': photos.get(a['name'])} for a in armes]
    return armes, json.loads((SRC / 'liaisons.json').read_text(encoding='utf-8'))


def check_photo(a: dict) -> list[str]:
    p = a.get('photo')
    if not p:
        return []
    out = [f'photo : {s}{ext} manque' for s in [slug(a['name'])] for ext in DECLINAISONS if not (PHOTOS / (s + ext)).exists()]
    if not p.get('licence') or not str(p.get('source')).startswith('https://'):
        out.append('photo sans licence ou sans source')
    if re.match(r'cc by', p.get('licence') or '', re.I) and not p.get('credit'):
        out.append('photo : auteur exigé par la licence')
    if len(p.get('credit') or '') > 255:
        out.append('photo : auteur trop long')
    return out


def check_arme(a: dict, pays: str) -> list[str]:
    out = []
    if a['category'] not in CATEGORIES:
        out.append('catégorie inconnue')
    if a.get('country') and f"'{a['country']}'" not in pays:
        out.append(f"pays {a['country']} inconnu")
    for col, (mini, maxi) in BORNES.items():
        v = a.get(col)
        if v is not None and (not isinstance(v, (int, float)) or not mini <= v <= maxi):
            out.append(f'{col} hors bornes : {v!r}')
        elif v is not None and round(v, 2) != v:  # colonnes à deux décimales : le rejeu réécrirait
            out.append(f'{col} : deux décimales au plus ({v!r})')
    for lang in ('fr', 'en'):
        if not (a.get('description') or {}).get(lang):
            out.append(f'description.{lang} vide')
    if a.get('history'):
        for lang in ('fr', 'en'):
            n = len(str(a['history'].get(lang) or '').split())
            if not MOTS[0] <= n <= MOTS[1]:
                out.append(f'history.{lang} : {n} mots')
        if not a.get('sources') or not all(re.match(r'^https?://\S+$', u) for u in a['sources']):
            out.append('history sans source valable')
    return [f"{a['name']} : {m}" for m in out + check_photo(a)]


def check(armes: list[dict], liaisons: dict) -> list[str]:
    pays = (BACKUP / 'db.sql').read_text(encoding='utf-8')
    fiches = {m.replace("''", "'") for p in BACKUP.glob('*.sql') if not p.name.startswith(('zz_', 'db.', 'timeline'))
              for m in re.findall(r"WHERE name = '((?:[^']|'')+)'", p.read_text(encoding='utf-8'))}
    out = [m for a in armes for m in check_arme(a, pays)]
    noms = [a['name'] for a in armes]
    out += [f'{n} : arme en double' for n in set(noms) if noms.count(n) > 1]
    slugs = [slug(a['name']) for a in armes if a.get('history')]
    out += [f'{s} : deux pages à la même adresse' for s in set(slugs) if slugs.count(s) > 1]
    out += [f'{f} : fiche inconnue' for f in liaisons if f not in fiches]
    out += [f'{f} : arme non déclarée {x}' for f, l in liaisons.items() for x in l if x not in set(noms)]
    out += [f'{d} : doublon encore employé' for d in DOUBLONS if d in noms]
    return out


def row(a: dict) -> str:
    photo = a.get('photo') or {}
    vals = {'name_en': a.get('name_en'), 'description': a['description']['fr'], 'description_en': a['description']['en'],
            'category': a['category'], 'maker': a.get('maker'),
            'history': (a.get('history') or {}).get('fr'), 'history_en': (a.get('history') or {}).get('en'),
            'sources': '\n'.join(dict.fromkeys(a.get('sources') or [])),
            'image_url': f"/assets/weapons/{slug(a['name'])}.jpg?v={photo['rev']}" if photo else None,
            **{f'image_{k}': photo.get(k) for k in ('credit', 'licence', 'source', 'width', 'height')},
            **{k: a.get(k) for k in BORNES}}
    return f"  ({', '.join([q(a['name']), q(a.get('country')), *(q(vals[c]) for c in COLS)])})"


def build(armes: list[dict], liaisons: dict) -> str:
    cols = list(COLS)
    liens = sorted((f, x) for f, l in liaisons.items() for x in l)
    cast = ', '.join(f'v.{c}::{t}' for c, t in COLS.items())
    return f"""{HEADER}
BEGIN;

CREATE TEMP TABLE v_armes (name text, country text, {', '.join(f'{c} {t}' for c, t in COLS.items())}) ON COMMIT DROP;
INSERT INTO v_armes (name, country, {', '.join(cols)}) VALUES
{(',' + chr(10)).join(row(a) for a in sorted(armes, key=lambda a: (a['category'], a['name'])))};

CREATE TEMP TABLE v_liens (avion text, arme text) ON COMMIT DROP;
INSERT INTO v_liens (avion, arme) VALUES
{(',' + chr(10)).join(f'  ({q(f)}, {q(x)})' for f, x in liens)};

INSERT INTO armement (name)
SELECT v.name FROM v_armes v WHERE NOT EXISTS (SELECT 1 FROM armement a WHERE a.name = v.name);

UPDATE armement a SET ({', '.join(cols)}, country_id) = ({cast}, c.id)
  FROM v_armes v LEFT JOIN countries c ON c.code = v.country
 WHERE a.name = v.name
   AND ({', '.join(f'a.{c}' for c in cols)}, a.country_id) IS DISTINCT FROM ({cast}, c.id);

-- Un appareil renommé ou absent perdrait ses armes sans bruit : le dire.
DO $$
DECLARE absents text;
BEGIN
  SELECT count(*) || ' appareil(s) sans fiche dans cette base : ' || left(string_agg(avion, ', ' ORDER BY avion), 300) INTO absents
    FROM (SELECT DISTINCT avion FROM v_liens v WHERE NOT EXISTS (SELECT 1 FROM airplanes p WHERE p.name = v.avion)) x
  HAVING count(*) > 0;
  IF absents IS NOT NULL THEN RAISE WARNING '%', absents; END IF;
END $$;

DELETE FROM airplane_armement l USING airplanes p, armement a
 WHERE p.id = l.id_airplane AND a.id = l.id_armement
   AND NOT EXISTS (SELECT 1 FROM v_liens v WHERE v.avion = p.name AND v.arme = a.name);

INSERT INTO airplane_armement (id_airplane, id_armement)
SELECT p.id, a.id FROM v_liens v JOIN airplanes p ON p.name = v.avion JOIN armement a ON a.name = v.arme
 WHERE NOT EXISTS (SELECT 1 FROM airplane_armement l WHERE l.id_airplane = p.id AND l.id_armement = a.id);

DELETE FROM armement a WHERE NOT EXISTS (SELECT 1 FROM v_armes v WHERE v.name = a.name)
   AND a.name IN ({', '.join(q(d) for d in DOUBLONS)});

COMMIT;
"""


def main() -> int:
    sys.stdout.reconfigure(encoding='utf-8')
    armes, liaisons = charger()
    problems = check(armes, liaisons)
    if problems:
        print('PROBLÈMES :\n  ' + '\n  '.join(problems), file=sys.stderr)
        return 1
    print(f"{len(armes)} armes, dont {sum(bool(a.get('history')) for a in armes)} avec page, "
          f"{sum(bool(a.get('photo')) for a in armes)} avec photo ; "
          f"{sum(len(l) for l in liaisons.values())} liaisons sur {len(liaisons)} fiches")
    if '--check' not in sys.argv:
        OUT.write_text(build(armes, liaisons), encoding='utf-8', newline='\n')
        print(f'→ {OUT.relative_to(ROOT)}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
