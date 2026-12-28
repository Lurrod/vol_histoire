"""Génère backend/db_backup/zz_operateurs.sql depuis tools/lots/operateurs/<fiche>.json.

Source unique des pays utilisateurs. Règles de saisie : operateurs/BRIEF.md.
  avion    : nom de la fiche ; article : page qui porte la liste
  pays     : {code: {statut, debut, fin, note {fr, en}, preuve, source, appui}}
  ecartes  : pays cités par l'article mais non retenus, et pourquoi (jamais publié)
Une fiche sans JSON garde son seul nombre d'opérateurs (airplanes.operators_count).

Le SQL produit est rejouable : un second passage n'écrit rien.

Usage : python tools/lots/operateurs_build.py [--check] [--preuves] [<slug> …]
  --check   : valide sans écrire
  --preuves : recherche aussi chaque extrait dans les articles de .lots/ (hors git)
"""
from __future__ import annotations

import json
import re
import sys
import unicodedata
from pathlib import Path

import operateurs_dossiers as dossiers

ROOT = Path(__file__).resolve().parents[2]
SRC = Path(__file__).resolve().parent / 'operateurs'
BACKUP = ROOT / 'backend' / 'db_backup'
OUT = BACKUP / 'zz_operateurs.sql'
# Ne décrivent pas une fiche : codes admis, avions sans utilisateur connu.
HORS_FICHES = {'pays.json', 'aucun.json'}

STATUTS = {'en_service': 'active', 'retire': 'retired', None: None}
APPUIS = ('ref', 'autre', 'article')
CHAMPS = {'statut', 'debut', 'fin', 'note', 'preuve', 'source', 'appui'}
NOTE_MAX = 80
PREUVE_MAX = 200

HEADER = """-- zz_operateurs.sql — pays utilisateurs de chaque avion. FICHIER GÉNÉRÉ par
-- tools/lots/operateurs_build.py depuis tools/lots/operateurs/*.json : ne pas
-- éditer à la main.
--
-- Joué APRÈS les fiches (ou les migrations 001 et 010). Source unique : les
-- liaisons qui n'y figurent pas sont supprimées. Rejouable : un second passage
-- n'écrit rien.
"""


def q(value) -> str:
    if value is None or value == '':
        return 'NULL'
    return str(value) if isinstance(value, int) else "'" + str(value).replace("'", "''") + "'"


def slug(name: str) -> str:
    plain = unicodedata.normalize('NFD', name).encode('ascii', 'ignore').decode().lower()
    return re.sub(r'[^a-z0-9]+', '-', plain).strip('-')


def charger(seuls: list[str]) -> list[dict]:
    chemins = [p for p in sorted(SRC.glob('*.json')) if p.name not in HORS_FICHES]
    absents = set(seuls) - {p.stem for p in chemins}
    if absents:
        raise SystemExit(f'fichier absent : {sorted(absents)}')
    return [{**json.loads(p.read_text(encoding='utf-8')), 'fichier': p.stem}
            for p in chemins if not seuls or p.stem in seuls]


def check_annees(ligne: dict) -> list[str]:
    out = []
    for cle in ('debut', 'fin'):
        v = ligne.get(cle)
        if v is not None and (not isinstance(v, int) or not 1940 <= v <= 2027):
            out.append(f'{cle} invalide : {v!r}')
            return out
    debut, fin = ligne.get('debut'), ligne.get('fin')
    if debut and fin and fin < debut:
        out.append(f'fin {fin} avant début {debut}')
    if fin and ligne.get('statut') == 'en_service':
        out.append('année de fin sur un avion en service')
    return out


def check_ligne(ligne: dict) -> list[str]:
    out = [f'champ inconnu {c}' for c in set(ligne) - CHAMPS]
    if ligne.get('statut') not in STATUTS:
        out.append(f"statut inconnu : {ligne.get('statut')!r}")
    if ligne.get('appui') not in APPUIS:
        out.append(f"appui inconnu : {ligne.get('appui')!r}")
    if not re.match(r'^https://\S+$', str(ligne.get('source'))):
        out.append('source absente ou sans https')
    if not 10 <= len(ligne.get('preuve') or '') <= PREUVE_MAX:
        out.append(f"preuve : {len(ligne.get('preuve') or '')} caractères")
    note = ligne.get('note')
    if note is not None:
        if set(note) != {'fr', 'en'} or not all(0 < len(note[k]) <= NOTE_MAX for k in ('fr', 'en')):
            out.append('note : fr et en, 80 caractères au plus')
        elif note['fr'].endswith('.') or note['en'].endswith('.'):
            out.append('note terminée par un point')
    return out + check_annees(ligne)


def check(fiches: list[dict]) -> list[str]:
    connus = {m.replace("''", "'") for p in BACKUP.glob('*.sql') if not p.name.startswith(('zz_', 'db.', 'timeline'))
              for m in re.findall(r"WHERE name = '((?:[^']|'')+)'", p.read_text(encoding='utf-8'))}
    admis = json.loads((SRC / 'pays.json').read_text(encoding='utf-8'))
    out = []
    for f in fiches:
        ou = f['fichier']
        if f.get('avion') not in connus:
            out.append(f"{ou} : fiche inconnue {f.get('avion')!r}")
        elif slug(f['avion']) != ou:
            out.append(f"{ou} : nom de fichier attendu {slug(f['avion'])}.json")
        if not f.get('pays'):
            out.append(f'{ou} : aucun pays')
        for code, ligne in (f.get('pays') or {}).items():
            problemes = ([] if code in admis else ['code pays inconnu']) + check_ligne(ligne)
            out += [f'{ou} / {code} : {m}' for m in problemes]
    return out


def check_referentiel(fiches: list[dict]) -> list[str]:
    """Un pays absent du référentiel perdrait ses lignes sans bruit au chargement."""
    out = []
    for nom, chemin in (('db.sql', BACKUP / 'db.sql'), ('001', ROOT / 'backend' / 'migrations' / '001_mise_a_niveau.sql')):
        texte = chemin.read_text(encoding='utf-8')
        manquants = sorted({c for f in fiches for c in f['pays'] if f"', '{c}'" not in texte})
        if manquants:
            out.append(f"pays à déclarer dans {nom} : {' '.join(manquants)}")
    return out


def serre(texte: str) -> str:
    return re.sub(r'\s+', ' ', texte)


def check_preuves(fiches: list[dict]) -> list[str]:
    """Chaque extrait tiré d'un article téléchargé s'y trouve mot pour mot."""
    par_nom = {f['name']: f for f in dossiers.catalogue()}
    out = []
    for f in fiches:
        article = dossiers.article(par_nom.get(f['avion'], {}))
        texte = article.read_text(encoding='utf-8') if article else ''
        corpus = serre('\n'.join([texte, *(p.read_text(encoding='utf-8') for p in dossiers.listes(texte))]))
        out += [f"{f['fichier']} / {code} : extrait introuvable dans l'article" for code, l in f['pays'].items()
                if 'wikipedia.org' in l['source'] and serre(l['preuve']) not in corpus]
    return out


def rows(fiches: list[dict]) -> list[str]:
    lignes = sorted(((f['avion'], code, l) for f in fiches for code, l in f['pays'].items()), key=lambda x: x[:2])
    return [f"  ({', '.join(q(v) for v in (avion, code, STATUTS[l['statut']], l.get('debut'), l.get('fin'), (l.get('note') or {}).get('fr'), (l.get('note') or {}).get('en'), l['source']))})"
            for avion, code, l in lignes]


def build(fiches: list[dict]) -> str:
    return f"""{HEADER}
BEGIN;

CREATE TEMP TABLE v_operateurs (avion text, pays text, status text, year_start smallint, year_end smallint,
                                note text, note_en text, source text) ON COMMIT DROP;
INSERT INTO v_operateurs (avion, pays, status, year_start, year_end, note, note_en, source) VALUES
{(',' + chr(10)).join(rows(fiches))};

-- Un appareil ou un pays absent perdrait ses lignes sans bruit : le dire.
DO $$
DECLARE absents text;
BEGIN
  SELECT string_agg(DISTINCT v.avion || ' / ' || v.pays, ', ') INTO absents
    FROM v_operateurs v
   WHERE NOT EXISTS (SELECT 1 FROM airplanes p WHERE p.name = v.avion)
      OR NOT EXISTS (SELECT 1 FROM countries c WHERE c.code = v.pays);
  IF absents IS NOT NULL THEN RAISE WARNING 'Fiche ou pays absent de cette base : %', left(absents, 300); END IF;
END $$;

DELETE FROM airplane_operators o USING airplanes p, countries c
 WHERE p.id = o.id_airplane AND c.id = o.id_country
   AND NOT EXISTS (SELECT 1 FROM v_operateurs v WHERE v.avion = p.name AND v.pays = c.code);

INSERT INTO airplane_operators AS o (id_airplane, id_country, status, year_start, year_end, note, note_en, source)
SELECT p.id, c.id, v.status, v.year_start, v.year_end, v.note, v.note_en, v.source
  FROM v_operateurs v JOIN airplanes p ON p.name = v.avion JOIN countries c ON c.code = v.pays
ON CONFLICT (id_airplane, id_country) DO UPDATE
   SET (status, year_start, year_end, note, note_en, source)
     = (EXCLUDED.status, EXCLUDED.year_start, EXCLUDED.year_end, EXCLUDED.note, EXCLUDED.note_en, EXCLUDED.source)
 WHERE (o.status, o.year_start, o.year_end, o.note, o.note_en, o.source)
       IS DISTINCT FROM (EXCLUDED.status, EXCLUDED.year_start, EXCLUDED.year_end, EXCLUDED.note, EXCLUDED.note_en, EXCLUDED.source);

COMMIT;
"""


def main() -> int:
    sys.stdout.reconfigure(encoding='utf-8')
    seuls = [a for a in sys.argv[1:] if not a.startswith('--')]
    fiches = charger(seuls)
    problems = check(fiches)
    if not problems and '--preuves' in sys.argv:
        problems = check_preuves(fiches)
    if not problems and not seuls:
        problems = check_referentiel(fiches)
    if problems:
        print('PROBLÈMES :\n  ' + '\n  '.join(problems), file=sys.stderr)
        return 1
    lignes = [l for f in fiches for l in f['pays'].values()]
    appuis = ', '.join(f"{sum(l['appui'] == a for l in lignes)} {a}" for a in APPUIS)
    print(f'{len(fiches)} fiches, {len(lignes)} pays utilisateurs ({appuis})')
    if '--check' not in sys.argv and not seuls:
        OUT.write_text(build(fiches), encoding='utf-8', newline='\n')
        print(f'→ {OUT.relative_to(ROOT)}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
