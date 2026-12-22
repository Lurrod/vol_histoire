"""Contours des lettres de l'image de partage des fiches.

    python scripts/build-share-glyphs.py

Le serveur compose cette image (backend/utils/share-card.js) avec sharp, dont
le rendu SVG prend les polices INSTALLÉES sur la machine : Barlow Condensed,
livrée en woff2 pour le navigateur, n'y est pas. Le texte est donc dessiné en
tracés, à partir des contours et du crénage extraits ici, une fois pour toutes.
À relancer seulement si la police change ; le fichier produit se committe.
"""
import json
import string
from pathlib import Path

from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.ttLib import TTFont

RACINE = Path(__file__).resolve().parent.parent
FONTS = RACINE / 'frontend' / 'fonts'
SORTIE = RACINE / 'backend' / 'utils' / 'share-glyphs.json'
GRAISSES = (500, 700)

LETTRES = string.printable[:95] + ''.join(chr(c) for c in range(0xA0, 0x180)) + 'ȘșȚț–—‘’“”…·•'


def fmt(v: float) -> str:
    return str(round(v))


def crenage(font: TTFont, noms: dict[str, str]) -> dict[str, int]:
    """Paires de crénage (GPOS, PairPos formats 1 et 2) utiles aux lettres gardées."""
    paires: dict[tuple[str, str], int] = {}
    if 'GPOS' not in font:
        return {}
    for lookup in font['GPOS'].table.LookupList.Lookup:
        for st in lookup.SubTable:
            st = getattr(st, 'ExtSubTable', None) or st
            if type(st).__name__ != 'PairPos':
                continue
            if st.Format == 1:
                for g1, ps in zip(st.Coverage.glyphs, st.PairSet):
                    for rec in ps.PairValueRecord:
                        paires.setdefault((g1, rec.SecondGlyph), getattr(rec.Value1, 'XAdvance', 0) or 0)
            else:
                c1, c2 = st.ClassDef1.classDefs, st.ClassDef2.classDefs
                for g1 in st.Coverage.glyphs:
                    rang = st.Class1Record[c1.get(g1, 0)].Class2Record
                    for g2 in noms.values():
                        v = getattr(rang[c2.get(g2, 0)].Value1, 'XAdvance', 0) or 0
                        paires.setdefault((g1, g2), v)
    return {a + b: v for a, na in noms.items() for b, nb in noms.items() if (v := paires.get((na, nb), 0))}


def graisse(poids: int) -> dict:
    font = TTFont(FONTS / f'BarlowCondensed-{poids}.woff2')
    cmap, gs, hmtx = font.getBestCmap(), font.getGlyphSet(), font['hmtx']
    noms = {c: cmap[ord(c)] for c in dict.fromkeys(LETTRES) if ord(c) in cmap}
    glyphes = {}
    for c, nom in noms.items():
        pen = SVGPathPen(gs, ntos=fmt)
        gs[nom].draw(pen)
        glyphes[c] = [hmtx[nom][0], pen.getCommands()]
    return {'unitsPerEm': font['head'].unitsPerEm, 'glyphs': glyphes, 'kerning': crenage(font, noms)}


def main() -> None:
    data = {str(p): graisse(p) for p in GRAISSES}
    SORTIE.write_text(json.dumps(data, ensure_ascii=False, separators=(',', ':')) + '\n', encoding='utf-8', newline='\n')
    for p, d in data.items():
        print(f'{p} : {len(d["glyphs"])} lettres, {len(d["kerning"])} paires')
    print(f'{SORTIE.relative_to(RACINE)} : {SORTIE.stat().st_size / 1024:.0f} Ko')


if __name__ == '__main__':
    main()
