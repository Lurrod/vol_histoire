"""Corrige le récit (FR/EN) de fiches déjà publiées.

Une correction touche trois endroits, que l'outil tient d'accord :
  - la fiche backend/db_backup/<slug>.sql (installation neuve) ;
  - sa source .lots/json/<slug>.json quand elle existe (gen_fiche.py) ;
  - un bloc gardé ajouté avant le COMMIT final de 001_mise_a_niveau.sql
    (bases déjà installées, dont la production).

  python -I tools/lots/corriger.py <corrections.json> "<commentaire>" [--check]

corrections.json est une liste ; chaque entrée nomme une fiche par `name`
(colonne airplanes.name) et porte, au choix :
  - "description_fr" et/ou "description_en" : récit complet réécrit ;
  - "edits" : [{"lang": "fr"|"en", "old": "…", "new": "…"}, …], remplacements
    appliqués dans l'ordre ;
et, en plus, "accroche_fr" / "accroche_en" : nouvelle accroche complète
(little_description, 255 caractères au plus, typographie déjà posée).

Contrôles (refus sans rien écrire) : fiche introuvable ou nommée deux fois ;
`old` absent ou présent plusieurs fois au moment de son remplacement ; un
`old` encore présent dans le texte final (le rejeu réécrirait) ; apostrophe
doublée ; trame de titres invalide ; récit complet hors 1 400 – 3 000
caractères ; texte final que le rejeu d'un replace() antérieur de 001
modifierait.
"""
import glob
import json
import os
import re
import sys

RACINE = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
FICHES = os.path.join(RACINE, 'backend', 'db_backup')
SOURCES = os.path.join(RACINE, '.lots', 'json')
MIGRATION = os.path.join(RACINE, 'backend', 'migrations', '001_mise_a_niveau.sql')
BS = chr(92)
TRAME = {
    'fr': ['Genèse', 'Conception', 'Essais', 'Carrière opérationnelle', "Place dans l'histoire"],
    'en': ['Genesis', 'Design', 'Testing', 'Operational career', 'Place in history'],
}
COLONNE = {'fr': 'description', 'en': 'description_en'}
RE_RECIT = {
    'fr': re.compile(r"E'(## Genèse(?:[^']|'')*)'"),
    'en': re.compile(r"E'(## Genesis(?:[^']|'')*)'"),
}


def esc(s):
    return s.replace(BS, BS + BS).replace("'", "''").replace('\n', BS + 'n')


def unesc(s):
    out, i = [], 0
    while i < len(s):
        c = s[i]
        if c == BS and i + 1 < len(s):
            out.append({'n': '\n', BS: BS, "'": "'"}.get(s[i + 1], s[i + 1]))
            i += 2
        elif c == "'" and s[i + 1:i + 2] == "'":
            out.append("'")
            i += 2
        else:
            out.append(c)
            i += 1
    return ''.join(out)


def lit(s):
    return "E'" + esc(s) + "'"


def charger_fiches():
    """name -> (chemin, texte du fichier, {'fr': récit, 'en': récit})."""
    fiches = {}
    for chemin in sorted(glob.glob(os.path.join(FICHES, '*.sql'))):
        texte = open(chemin, encoding='utf-8', newline='').read()
        m = re.search(r"INSERT INTO airplanes \(.*?VALUES \(\s*'((?:[^']|'')*)'", texte, re.S)
        if not m:
            continue
        recits = {}
        for lang, rx in RE_RECIT.items():
            trouves = rx.findall(texte)
            if len(trouves) == 1:
                recits[lang] = unesc(trouves[0])
        if len(recits) == 2:
            fiches[m.group(1).replace("''", "'")] = (chemin, texte, recits)
    return fiches


def paires_anterieures(sql):
    """Paires (ancien, nouveau) de tous les replace() déjà présents dans 001."""
    rx = re.compile(r",\s*(E?)'((?:[^']|'')*)',\s*(E?)'((?:[^']|'')*)'\s*\)")

    def val(prefixe, corps):
        return unesc(corps) if prefixe else corps.replace("''", "'")
    recits = ' '.join(s for s in re.split(r';\r?\n', sql) if re.search(r'replace\(\s*description', s))
    return {(val(a, b), val(c, d)) for a, b, c, d in rx.findall(recits) if b}


def rejeu_modifie(texte, paires):
    """Anciens motifs de 001 dont le rejeu changerait ce texte."""
    return {old for old, new in paires if old in texte and texte.replace(old, new) != texte}


def reporter_dans_anterieurs(sql, name, nouveaux):
    """Reporte le récit final dans les instructions de 001 qui posent déjà le récit complet.

    Une instruction antérieure `SET description = E'…'` gardée par IS DISTINCT FROM
    réécrirait l'ancien texte à chaque rejeu : le correctif ajouté en fin de fichier
    le corrigerait aussitôt, soit deux écritures par rejeu. On remplace donc ses
    littéraux par le texte final. Renvoie (sql, langues reportées).
    """
    nom = "WHERE name = '" + name.replace("'", "''") + "'"
    morceaux = re.split(r'(;\r?\n)', sql)
    reportees = set()
    for i, s in enumerate(morceaux):
        if nom not in s or not re.search(r"\bdescription(_en)?\s*=\s*E'## Gen", s):
            continue
        for lang, rx in RE_RECIT.items():
            if rx.search(s):
                s = rx.sub(lambda m, lang=lang: lit(nouveaux[lang]), s)
                reportees.add(lang)
        morceaux[i] = s
    return ''.join(morceaux), reportees


def verifier_trame(texte, lang):
    titres = re.findall(r'^## (.+)$', texte, re.M)
    attendus = TRAME[lang]
    if not titres or titres[0] != attendus[0] or titres[-1] != attendus[-1]:
        return 'trame : doit commencer par « %s » et finir par « %s »' % (attendus[0], attendus[-1])
    if any(t not in attendus for t in titres) or len(set(titres)) != len(titres):
        return 'trame : titre inconnu ou répété (%s)' % ', '.join(titres)
    if [t for t in attendus if t in titres] != titres:
        return 'trame : titres dans le désordre'
    return None


def appliquer(entree, recits):
    """Renvoie (nouveaux récits, remplacements par langue, erreurs)."""
    erreurs, nouveaux, remplacements = [], dict(recits), {'fr': [], 'en': []}
    complets = {lang: entree['description_' + lang] for lang in ('fr', 'en') if 'description_' + lang in entree}
    for lang, texte in complets.items():
        nouveaux[lang] = texte.replace('\r', '').strip()
        if not 1400 <= len(nouveaux[lang]) <= 3000:
            erreurs.append('%s : longueur %d hors 1 400 – 3 000' % (lang, len(nouveaux[lang])))
    for e in entree.get('edits', []):
        lang, old, new = e.get('lang'), e.get('old', ''), e.get('new', '')
        if lang not in ('fr', 'en') or not old or old == new:
            erreurs.append('remplacement invalide : %r' % (old[:60],))
            continue
        if lang in complets:
            erreurs.append('%s : récit complet et remplacements à la fois' % lang)
            continue
        n = nouveaux[lang].count(old)
        if n != 1:
            erreurs.append('%s : « %s » trouvé %d fois' % (lang, old[:70], n))
            continue
        nouveaux[lang] = nouveaux[lang].replace(old, new)
        remplacements[lang].append((old, new))
    for lang in ('fr', 'en'):
        for old, _ in remplacements[lang]:
            if old in nouveaux[lang]:
                erreurs.append('%s : « %s » reste dans le texte final (rejeu)' % (lang, old[:70]))
        if "''" in nouveaux[lang]:
            erreurs.append('%s : apostrophe doublée' % lang)
        if lang in complets:
            msg = verifier_trame(nouveaux[lang], lang)
            if msg:
                erreurs.append('%s : %s' % (lang, msg))
        elif re.findall(r'^## .+$', nouveaux[lang], re.M) != re.findall(r'^## .+$', recits[lang], re.M):
            erreurs.append('%s : les remplacements ont modifié les titres de section' % lang)
    return nouveaux, remplacements, complets, erreurs


def instruction(name, recits, nouveaux, remplacements, complets, reportees=frozenset()):
    sets, gardes_col, gardes_val = [], [], []
    for lang in ('fr', 'en'):
        if nouveaux[lang] == recits[lang] or lang in reportees:
            continue
        col = COLONNE[lang]
        if lang in complets:
            expr = lit(nouveaux[lang])
        else:
            expr = col
            for old, new in remplacements[lang]:
                expr = 'replace(%s, %s, %s)' % (expr, lit(old), lit(new))
        sets.append('%s = %s' % (col, expr))
        gardes_col.append(col)
        gardes_val.append(expr)
    if not sets:
        return None
    nom = "'" + name.replace("'", "''") + "'"
    if len(gardes_col) == 1:
        garde = '%s IS DISTINCT FROM %s' % (gardes_col[0], gardes_val[0])
    else:
        garde = '(%s) IS DISTINCT FROM (%s)' % (', '.join(gardes_col), ', '.join(gardes_val))
    return 'UPDATE airplanes\n   SET %s\n WHERE name = %s\n   AND %s;' % (',\n       '.join(sets), nom, garde)


def accroches(texte):
    """Littéraux SQL de little_description / little_description_en (5e et 6e valeurs)."""
    debut = re.search(r'VALUES \(', texte).end()
    valeurs = list(re.finditer(r"(E?)'((?:[^']|'')*)'", texte[debut:]))[4:6]
    return {lang: m.group(0) for lang, m in zip(('fr', 'en'), valeurs)}


def corriger_accroches(name, entree, texte):
    """Renvoie (texte de fiche modifié, nouvelles accroches, instruction SQL, erreurs)."""
    nouvelles = {lang: entree['accroche_' + lang].strip() for lang in ('fr', 'en') if 'accroche_' + lang in entree}
    if not nouvelles:
        return texte, {}, None, []
    erreurs, actuels = [], accroches(texte)
    sets, cols, vals = [], [], []
    for lang, valeur in nouvelles.items():
        if not valeur or len(valeur) > 255 or "''" in valeur or '\n' in valeur:
            erreurs.append('accroche %s invalide (vide, > 255, apostrophe doublée ou retour à la ligne)' % lang)
            continue
        if texte.count(actuels[lang]) != 1:
            erreurs.append('accroche %s : littéral actuel introuvable ou ambigu' % lang)
            continue
        neuf = "'" + valeur.replace("'", "''") + "'"
        texte = texte.replace(actuels[lang], neuf, 1)
        col = 'little_description' + ('_en' if lang == 'en' else '')
        sets.append('%s = %s' % (col, neuf))
        cols.append(col)
        vals.append(neuf)
    nom = "'" + name.replace("'", "''") + "'"
    garde = ('%s IS DISTINCT FROM %s' % (cols[0], vals[0]) if len(cols) == 1
             else '(%s) IS DISTINCT FROM (%s)' % (', '.join(cols), ', '.join(vals)))
    sql = 'UPDATE airplanes\n   SET %s\n WHERE name = %s\n   AND %s;' % (',\n       '.join(sets), nom, garde) if sets else None
    return texte, nouvelles, sql, erreurs


def main():
    args = [a for a in sys.argv[1:] if a != '--check']
    check = '--check' in sys.argv
    if len(args) != 2:
        sys.exit(__doc__)
    corrections = json.load(open(args[0], encoding='utf-8'))
    commentaire = args[1].strip()
    fiches = charger_fiches()
    sql = open(MIGRATION, encoding='utf-8', newline='').read()
    paires = paires_anterieures(sql)
    vus, erreurs, travaux = set(), [], []
    for entree in corrections:
        name = entree.get('name')
        if name in vus:
            erreurs.append('%s : nommée deux fois' % name)
            continue
        vus.add(name)
        if name not in fiches:
            erreurs.append('%s : fiche introuvable' % name)
            continue
        chemin, texte, recits = fiches[name]
        nouveaux, remplacements, complets, errs = appliquer(entree, recits)
        for lang in ('fr', 'en'):
            if nouveaux[lang] != recits[lang]:
                deja = rejeu_modifie(recits[lang], paires)
                for motif in sorted(rejeu_modifie(nouveaux[lang], paires) - deja):
                    errs.append("%s : le rejeu d'un replace() antérieur de 001 (« %s ») modifierait le texte"
                                % (lang, motif[:60]))
        texte, nouvelles, sql_acc, errs_acc = corriger_accroches(name, entree, texte)
        erreurs += ['%s — %s' % (name, e) for e in errs + errs_acc]
        reportees = set()
        if nouveaux != recits:
            sql, reportees = reporter_dans_anterieurs(sql, name, nouveaux)
            if reportees:
                print('%s : récit reporté dans une instruction antérieure de 001 (%s)' % (name, ', '.join(sorted(reportees))))
        sql_maj = '\n'.join(s for s in (instruction(name, recits, nouveaux, remplacements, complets, reportees),
                                        sql_acc) if s)
        if sql_maj or reportees:
            travaux.append((name, chemin, texte, recits, nouveaux, nouvelles, sql_maj))
    if erreurs:
        print('\n'.join(erreurs))
        sys.exit('%d erreur(s) : rien n\'a été écrit.' % len(erreurs))
    print('%d fiche(s) à corriger sur %d entrée(s).' % (len(travaux), len(corrections)))
    if check:
        return
    blocs = []
    for name, chemin, texte, recits, nouveaux, nouvelles, sql_maj in travaux:
        for lang in ('fr', 'en'):
            texte = texte.replace(lit(recits[lang]), lit(nouveaux[lang]), 1)
        open(chemin, 'w', encoding='utf-8', newline='').write(texte)
        source = os.path.join(SOURCES, os.path.splitext(os.path.basename(chemin))[0] + '.json')
        if os.path.exists(source):
            donnees = json.load(open(source, encoding='utf-8'))
            donnees['description'], donnees['description_en'] = nouveaux['fr'], nouveaux['en']
            for lang, valeur in nouvelles.items():
                donnees['little_description' + ('_en' if lang == 'en' else '')] = valeur
            with open(source, 'w', encoding='utf-8') as f:
                json.dump(donnees, f, ensure_ascii=False, indent=2)
                f.write('\n')
        if sql_maj:
            blocs.append(sql_maj)
    if blocs:
        entete = '\n'.join('-- ' + ligne if ligne else '--' for ligne in commentaire.split('\n'))
        bloc = (entete + '\n' + '\n'.join(blocs) + '\n\n').replace('\n', '\r\n')
        fin = sql.rindex('COMMIT;')
        sql = sql[:fin] + bloc + sql[fin:]
    open(MIGRATION, 'w', encoding='utf-8', newline='').write(sql)
    print('Fiches, sources et 001 écrits.')


if __name__ == '__main__':
    main()
