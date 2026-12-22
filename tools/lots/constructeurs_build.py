"""Génère backend/db_backup/zz_constructeurs.sql depuis tools/lots/constructeurs/<CODE>.json.

Pages constructeurs : création, fin, lieu, devenir, histoire (FR/EN), sources.

Chaque JSON porte :
  code            : manufacturer.code
  founded, ended  : années (ended = null si la société existe toujours)
  place, fate, history : {"fr", "en"} (paragraphes séparés par une ligne vide)
  sources         : [url, ...]
  note            : divergences entre sources, choix faits (jamais publié)

Le SQL produit est rejouable : chaque UPDATE est gardé par IS DISTINCT FROM.
Un constructeur dont le JSON disparaît perd son texte, donc sa page.

Usage : python tools/lots/constructeurs_build.py [--check]
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = Path(__file__).resolve().parent / 'constructeurs'
OUT = ROOT / 'backend' / 'db_backup' / 'zz_constructeurs.sql'
REFERENTIEL = ROOT / 'backend' / 'db_backup' / 'db.sql'

URL_RE = re.compile(r'^https?://\S+$')
COLS = ['founded', 'ended', 'place', 'place_en', 'fate', 'fate_en', 'history', 'history_en', 'sources']
PARAGRAPHES = (2, 5)

HEADER = """-- zz_constructeurs.sql — pages constructeurs. FICHIER GÉNÉRÉ par
-- tools/lots/constructeurs_build.py depuis tools/lots/constructeurs/*.json : ne
-- pas éditer à la main.
--
-- Joué APRÈS db.sql (ou les migrations 001 et 006) : il complète des lignes de
-- manufacturer existantes, repérées par leur code. Rejouable : un second
-- passage n'écrit rien.
"""


def q(value: str | None) -> str:
    return 'NULL::text' if not value else "'" + value.replace("'", "''") + "'"


def year(value: int | None) -> str:
    return 'NULL::smallint' if value is None else f'{value}::smallint'


def check(code: str, data: dict, known: str) -> list[str]:
    out = []
    if data.get('code') != code:
        out.append(f'code {data.get("code")!r} différent du nom de fichier')
    if f"'{code}'" not in known:
        out.append('code absent de db.sql')
    founded, ended = data.get('founded'), data.get('ended')
    if not isinstance(founded, int) or not 1850 <= founded <= 2100:
        out.append(f'année de création invalide : {founded!r}')
    elif ended is not None and (not isinstance(ended, int) or not founded <= ended <= 2100):
        out.append(f'année de fin invalide : {ended!r}')
    for field in ('place', 'fate', 'history'):
        for lang in ('fr', 'en'):
            if not str((data.get(field) or {}).get(lang) or '').strip():
                out.append(f'{field}.{lang} vide')
    counts = [len(re.split(r'\n{2,}', data['history'][lang].strip())) for lang in ('fr', 'en')] if not out else []
    if counts and (counts[0] != counts[1] or not PARAGRAPHES[0] <= counts[0] <= PARAGRAPHES[1]):
        out.append(f'paragraphes FR/EN : {counts}')
    sources = data.get('sources') or []
    if len(sources) < 2 or not all(URL_RE.match(u) for u in sources):
        out.append('au moins deux sources, toutes en http(s)')
    return [f'{code} : {m}' for m in out]


def row_sql(data: dict) -> str:
    vals = [year(data['founded']), year(data.get('ended'))]
    vals += [q(data[f][lang].strip()) for f in ('place', 'fate', 'history') for lang in ('fr', 'en')]
    vals.append(q('\n'.join(dict.fromkeys(data['sources']))))
    sets = ',\n       '.join(f'{c} = {v}' for c, v in zip(COLS, vals))
    return (f"UPDATE manufacturer SET {sets}\n WHERE code = '{data['code']}'\n"
            f"   AND ({', '.join(COLS)})\n       IS DISTINCT FROM ({', '.join(vals)});")


def main() -> int:
    sys.stdout.reconfigure(encoding='utf-8')
    known = REFERENTIEL.read_text(encoding='utf-8')
    rows = {p.stem: json.loads(p.read_text(encoding='utf-8')) for p in sorted(SRC.glob('*.json'))}
    problems = [m for code, data in rows.items() for m in check(code, data, known)]
    if problems:
        print('PROBLÈMES :\n  ' + '\n  '.join(problems), file=sys.stderr)
        return 1
    print(f'{len(rows)} constructeurs valides')
    if '--check' in sys.argv:
        return 0
    codes = ', '.join(f"'{c}'" for c in rows)
    clear = (f"UPDATE manufacturer SET {', '.join(f'{c} = NULL' for c in COLS)}\n"
             f" WHERE history IS NOT NULL AND code NOT IN ({codes});")
    sql = HEADER + '\nBEGIN;\n\n' + '\n\n'.join(row_sql(d) for d in rows.values()) + f'\n\n{clear}\n\nCOMMIT;\n'
    OUT.write_text(sql, encoding='utf-8', newline='\n')
    print(f'→ {OUT.relative_to(ROOT)}')
    return 0


if __name__ == '__main__':
    sys.exit(main())
