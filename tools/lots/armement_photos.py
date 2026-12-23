"""Cherche sur Wikimedia Commons des photos libres pour les pages armement.

  python -X utf8 tools/lots/armement_photos.py chercher [slug ...]
      -> .lots/armes/photos/<slug>.json : candidates classées
  python -X utf8 tools/lots/armement_photos.py apercus [slug ...]
      -> .lots/armes/photos/apercus/<slug>/NN.jpg
  python -X utf8 tools/lots/armement_photos.py planches [slug ...]
      -> .lots/armes/photos/planches/<slug>.jpg : planche numérotée à relire

  python -X utf8 tools/lots/armement_photos.py preciser <requetes.json>
      reprise des armes sans photo : {slug: [requête Commons, ...]}, puis aperçus et planche

Standards d'une photo d'arme :
  1. l'arme exacte de la page, vérifiée à l'œil (le nom du fichier ne prouve rien) ;
  2. l'arme seule, démontée de l'avion : musée, chariot, râtelier, salon ; à
     défaut sous l'avion en gros plan, puis en vol ; jamais un avion entier ;
  3. arme entière, nette, sujet principal, sans filigrane ni montage ;
  4. 1 000 px de large au moins après recadrage (700 px pour une pièce rare) ;
  5. licence libre (domaine public, CC0, CC BY, CC BY-SA), auteur relevé.
Une arme sans photo conforme garde sa page sans photo.

Une seule file vers l'API, trois vers les images ; ce qui est déjà là n'est pas redemandé.
"""
from __future__ import annotations

import html
import json
import re
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import requests

sys.path.insert(0, str(Path(__file__).resolve().parent))
from armement_build import charger, slug  # noqa: E402
from commons import UA  # noqa: E402  (identification demandée par Wikimedia)

RACINE = Path(__file__).resolve().parents[2]
ARMES = RACINE / '.lots' / 'armes'
SORTIE = ARMES / 'photos'
COMMONS = 'https://commons.wikimedia.org/w/api.php'
RECHERCHE = 'https://commons.wikimedia.org/w/rest.php/v1/search/page'  # list=search répond souvent « too busy »
PAUSE = 0.8
LARGEUR_MIN = 700
NB = 12

LICENCE = re.compile(r'^(public domain|pd\b.*|cc0.*|cc[ -]by(-sa)?[ -]\d\.\d.*|no restrictions)$', re.I)
SEULE = re.compile(r'museum|musée|museo|display|exhibit|preserved|stand|trolley|cart|rack|loading|load|ordnance|airshow|'
                   r'salon|expo|idex|maks|mockup|cutaway|bomb dump|weapons|inert|training round|army20\d\d|паралл', re.I)
HORS = re.compile(r'\b(map|logo|patch|insignia|diagram|drawing|schema|plan|3d|render|stamp|chart|graph|ship|destroyer|'
                  r'frigate|cruiser|submarine|tank|truck|launcher|container|crater|explosion|ceremony|portrait|'
                  r'document|poster|badge|coin|seal|signature|building|crew)\b', re.I)
MOT = {'canon': 'cannon', 'mitrailleuse': 'machine gun', 'air-air': 'missile', 'air-sol': 'missile',
       'antinavire': 'missile', 'antiradar': 'missile', 'croisiere': 'missile', 'bombe-guidee': 'bomb',
       'bombe': 'bomb', 'nucleaire': 'nuclear', 'roquette': 'rocket', 'torpille': 'torpedo',
       'mine-grenade': 'mine', 'autre': 'laser'}


def api(adresse, **params):
    params.update(format='json', formatversion=2)
    for essai in range(12):
        try:
            r = requests.get(adresse, params=params, headers=UA, timeout=60)
            if r.status_code == 200 and 'error' not in r.json():
                time.sleep(PAUSE)
                return r.json()
            attente = int(r.headers.get('retry-after') or 5) + 2 * essai
            print('  refus', r.status_code, r.text[:90].replace('\n', ' '), '- attente', attente, flush=True)
        except (requests.RequestException, ValueError):
            attente = 5 * (essai + 1)
        time.sleep(attente)
    raise RuntimeError(f'échec API {params}')


def nu(valeur):
    return re.sub(r'\s+', ' ', html.unescape(re.sub(r'<[^>]+>', ' ', valeur or ''))).strip()


def auteur(valeur):
    """Nom d'auteur affichable : sans les restes de mise en page de Commons."""
    t = re.sub(r'^\S*\.jpe?g\s*:\s*', '', nu(valeur), flags=re.I)
    t = re.sub(r'\(\s*(talk|contribs|license|User:[^)]*)(\s*·\s*\w+)*\s*\)', '', t, flags=re.I)
    t = re.sub(r'^(author|photo(graph)?(er)?|auteur|camera operator|service depicted)\s*:\s*', '', t, flags=re.I)
    t = re.sub(r'\bcamera operator\s*:\s*', '', t, flags=re.I)
    t = re.sub(r'\bunknown author\b', '', t, flags=re.I)
    t = re.sub(r'\s+', ' ', t).strip(' ,;')
    return t if len(t) <= 160 else t[:157].rstrip(' ,;') + '…'


def pages(**params):
    """Fichiers rendus par un générateur, avec taille, licence et aperçu."""
    d = api(COMMONS, action='query', prop='imageinfo', iiprop='url|size|extmetadata|mime', iiurlwidth=500,
            iiextmetadatafilter='LicenseShortName|Artist|ImageDescription', **params)
    return [(p['title'], p['imageinfo'][0]) for p in (d.get('query') or {}).get('pages', []) if p.get('imageinfo')]


def rechercher(texte, limite=40):
    """Fichiers trouvés par la recherche plein texte, dans l'ordre de pertinence."""
    noms = [p['title'] for p in api(RECHERCHE, q=texte, limit=limite)['pages']
            if re.search(r'^File:.*\.(jpe?g|png|tiff?)$', p['title'], re.I)]
    infos = dict(pages(titles='|'.join(noms))) if noms else {}
    return [(n, infos[n]) for n in noms if n in infos]


def titres(arme, articles):
    return (articles.get(arme['name']) or {}).get('titre')


def wikidata(articles):
    """{titre d'article: {categorie, image}} (P373, P18), par paquets de 50."""
    cache = SORTIE / 'wikidata.json'
    if cache.exists():
        return json.loads(cache.read_text(encoding='utf-8'))
    noms, elements = sorted({v['titre'] for v in articles.values()}), {}
    for i in range(0, len(noms), 50):
        q = api('https://en.wikipedia.org/w/api.php', action='query', prop='pageprops', ppprop='wikibase_item',
                titles='|'.join(noms[i:i + 50]))['query']
        elements.update({p['pageprops']['wikibase_item']: p['title'] for p in q['pages'] if p.get('pageprops')})
    ids, out = sorted(elements), {}
    for i in range(0, len(ids), 50):
        ent = api('https://www.wikidata.org/w/api.php', action='wbgetentities', props='claims|sitelinks',
                  sitefilter='commonswiki', ids='|'.join(ids[i:i + 50]))['entities']
        for q, e in ent.items():
            val = {k: [c['mainsnak']['datavalue']['value'] for c in e.get('claims', {}).get(k, [])
                       if 'datavalue' in c['mainsnak']] for k in ('P373', 'P18')}
            lien = (e.get('sitelinks') or {}).get('commonswiki', {}).get('title', '')
            categorie = (val['P373'] or [None])[0] or (lien[9:] if lien.startswith('Category:') else None)
            out[elements[q]] = {'categorie': categorie, 'images': val['P18']}
    cache.write_text(json.dumps(out, ensure_ascii=False, indent=1), encoding='utf-8')
    return out


def image_article(titre):
    """Fichiers cités par le wikitexte de l'article anglais."""
    f = ARMES / 'raw' / (re.sub(r'[\\/:*?"<>|]', '_', titre or '') + '.wiki')
    if not titre or not f.exists():
        return []
    texte = f.read_text(encoding='utf-8')
    return list(dict.fromkeys(m.strip().replace('_', ' ') for m in re.findall(
        r'(?:File:|Image:|=\s*)([^|\[\]{}=\n<>:]+?\.(?:jpe?g|png|tiff?))', texte, re.I)))[:12]


def jetons(arme, titre):
    """Désignations à retrouver dans le nom du fichier : « agm-65 », « maverick »."""
    base = f"{arme['name']} {arme.get('name_en') or ''} {titre or ''}".lower()
    vides = {'missile', 'bombe', 'bomb', 'nucleaire', 'nucléaire', 'nuclear', 'torpille', 'torpedo', 'canon', 'cannon',
             'machine', 'gun', 'the', 'mm', 'mk', 'mark', 'type', 'air', 'weapon', 'rocket', 'light', 'weight', 'family',
             'mitrailleuse', 'roquettes', 'aircraft', 'laser', 'guided'}
    return [m for m in dict.fromkeys(re.findall(r'[\w.\-/]+', base)) if len(m) > 1 and m not in vides]


def norme(texte):
    return re.sub(r'[\s_\-./]+', '', texte.lower())


def evaluer(titre, ii, origine, mots):
    meta = ii.get('extmetadata') or {}
    licence = nu((meta.get('LicenseShortName') or {}).get('value'))
    if ii.get('mime') not in ('image/jpeg', 'image/png', 'image/tiff') or not LICENCE.match(licence):
        return None
    if ii['width'] < LARGEUR_MIN:
        return None
    desc = nu((meta.get('ImageDescription') or {}).get('value'))
    nom, tout = norme(titre), norme(titre + desc[:400])
    score = {'P18': 9, 'article': 8, 'categorie': 6, 'sous-categorie': 4, 'recherche': 0}[origine]
    score += 5 * any(norme(m) in nom for m in mots) + 3 * any(norme(m) in tout for m in mots)
    score += 4 * bool(SEULE.search(titre + ' ' + desc[:400])) - 5 * bool(HORS.search(titre)) - 2 * bool(HORS.search(desc[:200]))
    score += min(ii['width'], 3000) / 1500 + (1 if ii['width'] > ii['height'] else -1)
    return {'titre': titre, 'score': round(score, 2), 'origine': origine, 'largeur': ii['width'], 'hauteur': ii['height'],
            'licence': licence, 'auteur': nu((meta.get('Artist') or {}).get('value'))[:200], 'description': desc[:400],
            'apercu': ii.get('thumburl') or ii['url'], 'url': ii['url'], 'page': ii.get('descriptionurl')}


def requetes(arme, titre):
    nom = re.sub(r'\s*\(.*?\)', '', titre or arme.get('name_en') or arme['name'])
    court = re.sub(r'\s*\(.*?\)|,', '', re.sub(r'^(Bombe nucléaire|Torpille|Grenade|Mitrailleuse) ', '', arme['name']))
    court = re.sub(r'\s\d+([,.]\d+)?(-\d+)? mm$', '', court)
    mot = MOT[arme['category']]
    return list(dict.fromkeys([f'{nom}', f'"{court}" {mot}']))


def chercher(arme, articles, wd):
    titre = titres(arme, articles)
    fiche, vus, mots = wd.get(titre) or {}, {}, jetons(arme, titre)

    def ajouter(liste, origine):
        for t, ii in liste:
            if t not in vus:
                vus[t] = evaluer(t, ii, origine, mots)

    def bonnes():
        return sum(1 for e in vus.values() if e and e['score'] >= 9)

    principales = fiche.get('images') or []
    citees = list(dict.fromkeys([*principales, *image_article(titre)]))
    if citees:
        trouvees = pages(titles='|'.join('File:' + n for n in citees))
        ajouter([x for x in trouvees if x[0][5:] in principales], 'P18')
        ajouter(trouvees, 'article')
    if fiche.get('categorie'):
        categorie = 'Category:' + fiche['categorie']
        ajouter(pages(generator='categorymembers', gcmtitle=categorie, gcmtype='file', gcmlimit=50), 'categorie')
        if bonnes() < 10:
            sous = api(COMMONS, action='query', list='categorymembers', cmtitle=categorie, cmtype='subcat', cmlimit=50)
            noms = sorted((m['title'] for m in sous['query']['categorymembers'] if not HORS.search(m['title'])),
                          key=lambda t: not SEULE.search(t))
            for sc in noms[:4]:
                ajouter(pages(generator='categorymembers', gcmtitle=sc, gcmtype='file', gcmlimit=50), 'sous-categorie')
    retenus = sorted((e for e in vus.values() if e), key=lambda e: -e['score'])[:NB]
    return {'arme': arme['name'], 'famille': arme['category'], 'article': titre, 'vus': len(vus), 'candidates': retenus}


def completer(arme, articles):
    """Seconde passe : recherche plein texte (lente, vite saturée) là où la catégorie donne peu."""
    f = SORTIE / f"{slug(arme['name'])}.json"
    d = json.loads(f.read_text(encoding='utf-8'))
    if d.get('recherche') or sum(c['score'] >= 9 for c in d['candidates']) >= 6:
        return False
    connus, mots = {c['titre']: c for c in d['candidates']}, jetons(arme, d['article'])
    for texte in requetes(arme, d['article']):
        for t, ii in rechercher(texte):
            if t not in connus and (e := evaluer(t, ii, 'recherche', mots)):
                connus[t] = e
    # Les candidates déjà numérotées gardent leur rang : leurs aperçus sont peut-être là.
    neuves = sorted((c for t, c in connus.items() if c not in d['candidates']), key=lambda e: -e['score'])
    d['candidates'] += neuves[:max(4, NB - len(d['candidates']))]
    d['recherche'] = True
    f.write_text(json.dumps(d, ensure_ascii=False, indent=1), encoding='utf-8')
    return True


def preciser(fichier):
    """Reprise des armes sans photo : requêtes écrites à la main, {slug: [requête, ...]}.

    Les nouvelles candidates remplacent les anciennes (gardées dans `ecartees`).
    """
    for s, textes in json.loads(Path(fichier).read_text(encoding='utf-8')).items():
        f = SORTIE / f'{s}.json'
        d = json.loads(f.read_text(encoding='utf-8'))
        if d.get('requetes') == textes:
            continue
        vues, neuves = {c['titre'] for c in d['candidates'] + d.get('ecartees', [])}, {}
        mots = [m for texte in textes for m in re.findall(r'[\w.\-/]+', texte.lower()) if re.search(r'\d', m)]
        for texte in textes:
            for rang, (t, ii) in enumerate(rechercher(texte)):
                if t not in vues and t not in neuves and (e := evaluer(t, ii, 'recherche', mots or [textes[0]])):
                    neuves[t] = {**e, 'score': round(e['score'] - rang / 10, 2)}
        d['ecartees'] = d['candidates'] + d.get('ecartees', [])
        d['candidates'] = sorted(neuves.values(), key=lambda e: -e['score'])[:NB]
        d['requetes'] = textes
        f.write_text(json.dumps(d, ensure_ascii=False, indent=1), encoding='utf-8')
        for vieux in [*(SORTIE / 'apercus' / s).glob('*.jpg'), SORTIE / 'planches' / f'{s}.jpg']:
            vieux.unlink(missing_ok=True)
        apercus(s)
        planche(s)
        print(f"{d['arme']} : {len(neuves)} nouvelles, {len(d['candidates'])} gardées", flush=True)


def apercu(url, cible):
    for essai in range(8):
        try:
            r = requests.get(url, headers=UA, timeout=60)
            if r.status_code == 200:
                cible.write_bytes(r.content)
                time.sleep(0.5)
                return
            attente = int(r.headers.get('retry-after') or 10) + 10 * essai
            print('  image refusée', r.status_code, '- attente', attente, flush=True)
        except requests.RequestException:
            attente = 10
        time.sleep(attente)


def apercus(s):
    f = SORTIE / f'{s}.json'
    if not f.exists():
        return False
    dossier = SORTIE / 'apercus' / s
    dossier.mkdir(parents=True, exist_ok=True)
    manquent = [(c['apercu'], dossier / f'{i:02d}.jpg')
                for i, c in enumerate(json.loads(f.read_text(encoding='utf-8'))['candidates'], 1)]
    with ThreadPoolExecutor(3) as fil:
        list(fil.map(lambda x: x[1].exists() or apercu(*x), manquent))
    return True


def planche(s):
    from PIL import Image, ImageDraw, ImageFont
    d = json.loads((SORTIE / f'{s}.json').read_text(encoding='utf-8'))
    l, h, bas, cols = 380, 270, 34, 4
    n = max(1, len(d['candidates']))
    img = Image.new('RGB', (cols * l, 40 + -(-n // cols) * (h + bas)), '#181818')
    tr = ImageDraw.Draw(img)
    gros, petit = (ImageFont.truetype('arial.ttf', t) for t in (24, 13))
    tr.text((8, 6), f"{d['arme']}  [{d['famille']}]", fill='#ffd27f', font=gros)
    for i, c in enumerate(d['candidates']):
        x, y = i % cols * l, 40 + i // cols * (h + bas)
        try:
            im = Image.open(SORTIE / 'apercus' / s / f'{i + 1:02d}.jpg').convert('RGB')
            im.thumbnail((l - 6, h - 4))
            img.paste(im, (x + (l - im.width) // 2, y + (h - im.height) // 2))
        except OSError:
            tr.text((x + 20, y + 100), 'aperçu absent', fill='white', font=petit)
        tr.text((x + 6, y + h), f"{i + 1}", fill='#ffd27f', font=gros)
        tr.text((x + 38, y + h), f"{c['titre'][5:60]}", fill='white', font=petit)
        tr.text((x + 38, y + h + 15), f"{c['largeur']}x{c['hauteur']} {c['licence']}", fill='#aaa', font=petit)
    (SORTIE / 'planches').mkdir(exist_ok=True)
    img.save(SORTIE / 'planches' / f'{s}.jpg', quality=82)


def main():
    action, choix = sys.argv[1], set(sys.argv[2:])
    if action == 'preciser':
        preciser(sys.argv[2])
        return
    armes = [a for a in charger()[0] if a.get('history') and (not choix or slug(a['name']) in choix)]
    if action == 'chercher':
        articles = json.loads((ARMES / 'articles.json').read_text(encoding='utf-8'))
        wd = wikidata(articles)
        for i, a in enumerate(armes, 1):
            f = SORTIE / f"{slug(a['name'])}.json"
            if f.exists() and not choix:
                continue
            try:
                r = chercher(a, articles, wd)
                f.write_text(json.dumps(r, ensure_ascii=False, indent=1), encoding='utf-8')
                print(f"{i}/{len(armes)} {a['name']} : {r['vus']} vus, {len(r['candidates'])} gardées", flush=True)
            except Exception as exc:  # noqa: BLE001 - on poursuit la file, l'arme sera reprise au passage suivant
                print(f"!! {a['name']} : {exc}", flush=True)
        for i, a in enumerate(armes, 1):
            try:
                if completer(a, articles):
                    print(f"recherche {i}/{len(armes)} {a['name']}", flush=True)
            except Exception as exc:  # noqa: BLE001
                print(f"!! recherche {a['name']} : {exc}", flush=True)
        (SORTIE / 'fini').touch()
        return
    for a in armes:
        s = slug(a['name'])
        while action == 'apercus' and not apercus(s):  # suit la recherche en cours
            if (SORTIE / 'fini').exists():
                break
            time.sleep(10)
        if (SORTIE / f'{s}.json').exists():
            planche(s)
    print('terminé', flush=True)


if __name__ == '__main__':
    main()
