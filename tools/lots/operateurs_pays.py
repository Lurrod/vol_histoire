"""Déclare les pays cités par tools/lots/operateurs/*.json et absents du référentiel.

Un pays absent de db.sql ferait disparaître ses lignes sans erreur au chargement ; absent de
shared/alpha3.js, il perdrait son drapeau. Le script complète, sans toucher à l'existant :
  backend/db_backup/db.sql, backend/migrations/001_mise_a_niveau.sql (section 2),
  frontend/js/shared/alpha3.js, frontend/assets/flags/<alpha2>.png (flagcdn.com, domaine public).
Les États disparus (dd, vns, ymd) n'y sont pas : déposer leur drapeau à la main (PNG, 80 px de large).

Usage : python tools/lots/operateurs_pays.py [--check]
"""
from __future__ import annotations

import json
import re
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = Path(__file__).resolve().parent / 'operateurs'
DB = ROOT / 'backend' / 'db_backup' / 'db.sql'
MIGRATION = ROOT / 'backend' / 'migrations' / '001_mise_a_niveau.sql'
ALPHA3 = ROOT / 'frontend' / 'js' / 'shared' / 'alpha3.js'
DRAPEAUX = ROOT / 'frontend' / 'assets' / 'flags'
UA = {'User-Agent': 'catalogue-tools/1.0'}
# Dernière ligne du bloc pays de 001 : les nouveaux s'insèrent après elle.
GARDE = re.compile(r"WHERE NOT EXISTS \(SELECT 1 FROM countries WHERE code = '[A-Z]{3}'\);\n")


def lire(p: Path) -> str:
    return p.read_text(encoding='utf-8')


def ecrire(p: Path, texte: str) -> None:
    p.write_text(texte, encoding='utf-8', newline='\n')


def q(s: str) -> str:
    return "'" + s.replace("'", "''") + "'"


def dans_db(texte: str, nouveaux: dict) -> str:
    debut = texte.index('INSERT INTO countries')
    fin = texte.index(';', debut)
    lignes = ''.join(f",\n({q(p['fr'])}, {q(p['en'])}, '{c}')" for c, p in nouveaux.items())
    return texte[:fin] + lignes + texte[fin:]


def dans_001(texte: str, nouveaux: dict) -> str:
    fin = [m.end() for m in GARDE.finditer(texte)][-1]
    blocs = ''.join(f"INSERT INTO countries (name, name_en, code)\nSELECT {q(p['fr'])}, {q(p['en'])}, '{c}'\n"
                    f"WHERE NOT EXISTS (SELECT 1 FROM countries WHERE code = '{c}');\n" for c, p in nouveaux.items())
    return texte[:fin] + blocs + texte[fin:]


def dans_alpha3(texte: str, nouveaux: dict) -> str:
    entrees = [f"{c}: '{p['drapeau']}'," for c, p in nouveaux.items()]
    lignes = ''.join('  ' + ' '.join(entrees[i:i + 6]) + '\n' for i in range(0, len(entrees), 6))
    fin = texte.rindex('};')
    return texte[:fin] + lignes + texte[fin:]


def drapeau(alpha2: str) -> str | None:
    """Télécharge un drapeau manquant ; renvoie un message s'il reste à fournir."""
    cible = DRAPEAUX / f'{alpha2}.png'
    if cible.exists():
        return None
    if len(alpha2) != 2 or alpha2 == 'dd':
        return f'drapeau à déposer à la main : {cible.name}'
    requete = urllib.request.Request(f'https://flagcdn.com/w80/{alpha2}.png', headers=UA)
    with urllib.request.urlopen(requete, timeout=20) as rep:
        octets = rep.read()
    if not octets.startswith(b'\x89PNG'):
        return f'{alpha2} : réponse inattendue'
    cible.write_bytes(octets)
    return None


def main() -> int:
    sys.stdout.reconfigure(encoding='utf-8')
    pays = json.loads(lire(SRC / 'pays.json'))
    cites = {c for p in SRC.glob('*.json') if p.name not in ('pays.json', 'aucun.json') for c in json.loads(lire(p))['pays']}
    db, migration, alpha3 = lire(DB), lire(MIGRATION), lire(ALPHA3)

    def manquants(present) -> dict:
        return {c: pays[c] for c in sorted(cites) if not present(c)}
    a_db = manquants(lambda c: f"', '{c}')" in db)
    a_001 = manquants(lambda c: f"countries WHERE code = '{c}');" in migration)
    a_alpha3 = manquants(lambda c: re.search(rf'\b{c}: ', alpha3))
    print(f'{len(cites)} pays cités ; à déclarer : {len(a_db)} dans db.sql, {len(a_001)} dans 001, {len(a_alpha3)} dans alpha3.js')
    if '--check' in sys.argv:
        return 1 if a_db or a_001 or a_alpha3 else 0
    if a_db:
        ecrire(DB, dans_db(db, a_db))
    if a_001:
        ecrire(MIGRATION, dans_001(migration, a_001))
    if a_alpha3:
        ecrire(ALPHA3, dans_alpha3(alpha3, a_alpha3))
    for message in filter(None, (drapeau(pays[c]['drapeau']) for c in sorted(cites))):
        print(message)
    return 0


if __name__ == '__main__':
    sys.exit(main())
