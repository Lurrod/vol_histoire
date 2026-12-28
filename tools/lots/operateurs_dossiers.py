"""Prépare les dossiers de preuves des pays utilisateurs, puis compile les décisions des lots.

  python -X utf8 tools/lots/operateurs_dossiers.py dossiers
      .lots/operateurs/catalogue.json + articles + registres → .lots/operateurs/dossiers/<slug>.txt
  python -X utf8 tools/lots/operateurs_dossiers.py compiler <lot.txt> [<lot.txt> …] [--ecrire]
      décisions relues → tools/lots/operateurs/<slug>.json et aucun.json

Un lot ne recopie pas ses preuves : il cite des repères, que ce script retrouve et contrôle.
  W123   ligne 123 de l'article de la fiche ; L2.45 : ligne 45 de sa 2e liste d'utilisateurs
  S123   ligne du registre des transferts d'armes du SIPRI ; F123 : annuaire FlightGlobal 2020
  https… autre page, avec l'extrait copié
Format d'un lot : operateurs/BRIEF.md. Toute année citée doit figurer dans une des preuves citées.

Fichiers de travail (hors git) : .lots/operateurs/{catalogue.json,articles,registre} et .lots/specs7/raw.
"""
from __future__ import annotations

import csv
import json
import re
import sys
import unicodedata
import urllib.parse
from functools import lru_cache
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SRC = Path(__file__).resolve().parent / 'operateurs'
LOTS = ROOT / '.lots' / 'operateurs'
LISTES = LOTS / 'articles'
REGISTRE = LOTS / 'registre'
DOSSIERS = LOTS / 'dossiers'
SPECS = ROOT / '.lots' / 'specs7'
RAW = SPECS / 'raw'

URL_SIPRI = 'https://armstransfers.sipri.org/ArmsTransfer/TransferRegister'
URL_WAF = 'https://archive.org/details/worldairforces2020'
PREUVE_MAX = 200
STATUTS = {'s': 'en_service', 'r': 'retire', '?': None}

# Listes d'utilisateurs renommées sur Wikipédia depuis le téléchargement des articles.
LISTES_RENOMMEES = {
    'List of F-104 Starfighter operators': 'List of Lockheed F-104 Starfighter operators',
    'List of F-15 operators': 'List of McDonnell Douglas F-15 Eagle operators',
    'List of A-6 Intruder operators': 'List of Grumman A-6 Intruder operators',
    'List of B-29 Superfortress operators': 'List of Boeing B-29 Superfortress operators',
    'List of Douglas C-54 Skymaster operators': 'List of Douglas DC-4 operators',
}
# Noms anglais des registres qui diffèrent de pays.json, États disparus compris.
AUTRES_NOMS = {
    'Soviet Union': 'RUS', 'USSR': 'RUS', 'Russian Federation': 'RUS', 'Turkiye': 'TUR', 'Türkiye': 'TUR', 'UAE': 'ARE',
    'North Yemen': 'YEM', 'South Yemen': 'YMD', 'South Vietnam': 'VNS', 'North Vietnam': 'VNM', 'Viet Nam': 'VNM',
    'East Germany (GDR)': 'DDR', 'East Germany': 'DDR', 'German Democratic Republic': 'DDR', 'West Germany': 'DEU', 'Czechia': 'CZE', 'Czech Republic': 'CZE',
    'Czechoslovakia': 'CSK', 'Yugoslavia': 'YUG', 'SFR Yugoslavia': 'YUG', 'Zaire': 'COD', 'DR Congo': 'COD', 'Democratic Republic of the Congo': 'COD',
    'Democratic Republic of Congo': 'COD', 'Republic of the Congo': 'COG', 'Congo': 'COG', 'Burma': 'MMR', 'Myanmar': 'MMR',
    'Ceylon': 'LKA', 'Rhodesia': 'ZWE', 'Southern Rhodesia': 'ZWE', 'Upper Volta': 'BFA', 'Dahomey': 'BEN', "Cote d'Ivoire": 'CIV', 'Ivory Coast': 'CIV',
    'Bosnia-Herzegovina': 'BIH', 'Bosnia and Herzegovina': 'BIH', 'Swaziland': 'SWZ', 'eSwatini': 'SWZ', 'Eswatini': 'SWZ',
    'Macedonia': 'MKD', 'North Macedonia': 'MKD', 'South Korea': 'ROK', 'North Korea': 'PRK', "People's Republic of China": 'CHN', 'China': 'CHN',
    'Republic of China': 'TWN', 'Taiwan': 'TWN', 'United States of America': 'USA', 'Cape Verde': 'CPV', 'Cabo Verde': 'CPV', 'Timor-Leste': 'TLS',
    'United Arab Republic': 'EGY', 'Brunei Darussalam': 'BRN', 'Brunei': 'BRN', 'Khmer Republic': 'KHM', 'Kampuchea': 'KHM', 'South Rhodesia': 'ZWE',
    'Yemen Arab Republic (North Yemen)': 'YEM', 'Serbia and Montenegro': 'SRB', 'FR Yugoslavia': 'SRB', 'Trinidad & Tobago': 'TTO', 'Papua-New Guinea': 'PNG', 'Great Britain': 'GBR', 'UK': 'GBR',
}
# Codes des drapeaux de Wikipédia (CIO, FIFA, États disparus) qui diffèrent des nôtres.
CODES_WIKI = {
    'ROK': 'KOR', 'SGP': 'SIN', 'DEU': 'GER|FRG', 'DDR': 'GDR', 'NLD': 'NED', 'CHE': 'SUI', 'DNK': 'DEN', 'GRC': 'GRE', 'PRT': 'POR', 'ZAF': 'RSA',
    'SAU': 'KSA', 'ARE': 'UAE', 'IRN': 'IRI', 'IDN': 'INA', 'PHL': 'PHI', 'MYS': 'MAS', 'VNM': 'VIE', 'KWT': 'KUW', 'DZA': 'ALG', 'CHL': 'CHI',
    'HRV': 'CRO', 'BGR': 'BUL', 'LVA': 'LAT', 'SVN': 'SLO', 'URY': 'URU', 'PRY': 'PAR', 'HND': 'HON', 'GTM': 'GUA', 'SLV': 'ESA', 'CRI': 'CRC',
    'HTI': 'HAI', 'NGA': 'NGR', 'LBY': 'LBA', 'SDN': 'SUD', 'ZWE': 'ZIM|RHO', 'ZMB': 'ZAM', 'AGO': 'ANG', 'TZA': 'TAN', 'MDG': 'MAD', 'COG': 'CGO',
    'TCD': 'CHA', 'TGO': 'TOG', 'LKA': 'SRI', 'BGD': 'BAN', 'MMR': 'MYA|BIR', 'KHM': 'CAM', 'OMN': 'OMA', 'LBN': 'LIB|LEB', 'MNG': 'MGL',
    'RUS': 'SOV|URS|USSR', 'CSK': 'CZS|TCH', 'VNS': 'RVN|VNM', 'YUG': 'SFR|SCG', 'GBR': 'UK', 'TWN': 'ROC|TPE', 'CHN': 'PRC', 'BFA': 'BUR',
    'MUS': 'MRI', 'NER': 'NIG', 'NPL': 'NEP', 'BTN': 'BHU', 'BWA': 'BOT', 'LSO': 'LES', 'MWI': 'MAW', 'SYC': 'SEY', 'NIC': 'NCA', 'TTO': 'TRI',
}
# Mots qui, dans une phrase, disent le pays sans le nommer.
ADJECTIFS = {
    'USA': r'U\.?S\.? |USAF|American|United States|Navy|Marine Corps|Army', 'GBR': r'RAF|British|Royal Navy|United Kingdom|Fleet Air Arm|Royal Air Force',
    'RUS': r'Soviet|Russia|VVS', 'FRA': r'French|France|Armée|Aéronavale|Aeronavale', 'DEU': r'German|Luftwaffe|Marineflieger', 'ITA': r'Italian|Italy|Aeronautica',
    'CHN': r'China|Chinese|PLA', 'JPN': r'Japan|JASDF|JMSDF|JGSDF', 'ISR': r'Israel|IAF|IDF', 'IND': r'India|IAF', 'CAN': r'Canad|RCAF',
    'SWE': r'Swed|Flygvapnet', 'BRA': r'Brazil|FAB', 'ARG': r'Argentin', 'TUR': r'Turk', 'IRN': r'Iran', 'POL': r'Polish|Poland',
    'CSK': r'Czechoslovak', 'CZE': r'Czech', 'YUG': r'Yugoslav', 'ROU': r'Romania', 'ESP': r'Spain|Spanish|Ejército', 'ROK': r'South Korea|ROKAF|Korean', 'PRK': r'North Korea',
    'TWN': r'Taiwan|ROCAF|Republic of China', 'AUS': r'Austral|RAAF', 'ZAF': r'South Africa|SAAF', 'UKR': r'Ukrain', 'EGY': r'Egypt', 'PAK': r'Pakistan|PAF',
    'CHE': r'Swiss|Switzerland', 'NZL': r'New Zealand|RNZAF', 'NLD': r'Dutch|Netherlands', 'BEL': r'Belgi', 'AUT': r'Austria', 'FIN': r'Finnish|Finland', 'NOR': r'Norw', 'DNK': r'Danish|Denmark',
}
SERVICE = re.compile(r'entered (?:\w+ )?service|in service|deliver|squadron|operat|retire|withdrawn|fleet|phased out|received|acquired', re.I)
REF = re.compile(r'<ref|\{\{\s*(?:sfn|harv|r\||rp)', re.I)
MOTS_VIDES = set('the and of aircraft air force ii iii iv mk block super series military light jet trainer drone uav army navy new model type '
                 'boeing lockheed martin douglas mcdonnell north american northrop grumman general dynamics atomics convair republic fairchild vought curtiss bell cessna beechcraft '
                 'piper mikoyan gurevich sukhoi tupolev iliouchine ilyushin antonov yakovlev beriev myasishchev hawker siddeley bae british aerospace vickers avro gloster bristol '
                 'blackburn handley page short armstrong whitworth havilland canada canadair fairey westland percival scottish aviation dassault breguet nord sud sncase sncaso sncan '
                 'morane saulnier potez fouga latecoere aerospatiale airbus casa hispano dornier messerschmitt fiat aermacchi alenia leonardo aeritalia siai marchetti piaggio macchi '
                 'saab embraer neiva fma hal hindustan mitsubishi kawasaki fuji shinmaywa shin meiwa chengdu shenyang xian harbin hongdu nanchang shaanxi guizhou casc caig avic kai iai elbit '
                 'aeronautics israel tai baykar pzl mielec aero let avia pilatus sepecat panavia international fokker lisunov max holste grob aviation systems eagle'.split())


def norm(s: str) -> str:
    return re.sub(r'[^a-z0-9]+', '', unicodedata.normalize('NFD', s).encode('ascii', 'ignore').decode().lower())


def slug(s: str) -> str:
    plain = unicodedata.normalize('NFD', s).encode('ascii', 'ignore').decode().lower()
    return re.sub(r'[^a-z0-9]+', '-', plain).strip('-')


def lire_json(p: Path):
    return json.loads(p.read_text(encoding='utf-8'))


@lru_cache(None)
def pays() -> dict:
    return lire_json(SRC / 'pays.json')


@lru_cache(None)
def codes_par_nom() -> dict:
    return {**{p['en']: c for c, p in pays().items()}, **AUTRES_NOMS}


# ---------------------------------------------------------------- registres

@lru_cache(None)
def sipri() -> tuple:
    """Livraisons d'avions (le numéro d'une ligne est son repère S)."""
    out = []
    for p in sorted(REGISTRE.glob('sipri-*.csv')):
        for r in csv.reader(p.open(encoding='utf-8')):
            if len(r) >= 13 and re.search(r'\d{4}', r[10]) and re.search(r'aircraft|drone', r[7]) and not re.search(r'engine|system|radar|gun|carrier', r[7]):
                out.append(tuple(c.strip() for c in r[:13]))
    return tuple(out)


@lru_cache(None)
def annuaire() -> tuple:
    """(pays, type, effectif) de l'annuaire FlightGlobal 2020 ; les seules commandes sont écartées."""
    import fitz
    connus = {n.upper(): c for n, c in codes_par_nom().items()}
    out, code, col, attente = [], None, {}, None
    for page in fitz.open(REGISTRE / 'waf2020.pdf'):
        for bloc in page.get_text('dict')['blocks']:
            for ligne in bloc.get('lines', []):
                t = ' '.join(s['text'] for s in ligne['spans']).strip()
                x = (ligne['bbox'][0] + ligne['bbox'][2]) / 2
                if t.upper() == t and t in connus:
                    code, attente = connus[t], None
                elif t in ('Active', 'Ordered'):
                    col[t], attente = x, None
                elif re.fullmatch(r'[\d,]+\*?', t):
                    if attente and code and abs(x - col.get('Active', x)) <= abs(x - col.get('Ordered', x + 999)):
                        out.append((code, attente, t))
                    attente = None if attente and code else attente
                elif t:
                    attente = t
    return tuple(out)


# ---------------------------------------------------------------- articles

@lru_cache(None)
def fichiers_articles() -> dict:
    return {norm(p.stem): p for p in RAW.glob('*.wiki')} | {norm(p.stem): p for p in (LOTS / 'complements').glob('*.wiki')}


@lru_cache(None)
def redirections() -> dict:
    r = lire_json(SPECS / 'redirections.json')
    return r | {v: k for k, v in r.items() if v not in r}


def article(fiche: dict) -> Path | None:
    titre = urllib.parse.unquote((fiche.get('wiki') or '').split('/wiki/')[-1]).split('#')[0].replace('_', ' ')
    for t in (titre, redirections().get(titre, '')):
        if t and norm(t) in fichiers_articles():
            return fichiers_articles()[norm(t)]
    return None


@lru_cache(None)
def lignes(p: Path) -> tuple:
    return tuple(p.read_text(encoding='utf-8').split('\n'))


def listes(texte: str) -> list[Path]:
    par_nom = {norm(p.stem): p for p in LISTES.glob('*.wiki')}
    out = []
    for m in re.finditer(r'\{\{\s*(?:main|see also|further|main article)[^}]*\|\s*(List of [^}|]*operators[^}|]*|[^}|]*operators)\s*[|}]', texte, re.I):
        t = m[1].split('#')[0].strip()
        p = par_nom.get(norm(LISTES_RENOMMEES.get(t, t)))
        if p and p not in out:
            out.append(p)
    return out


def propre(t: str, maxi: int = 420) -> str:
    """Wikitexte lisible : les références deviennent [réf …]."""
    t = re.sub(r'<!--.*?-->', '', t)
    def ref(m):
        nom = re.search(r'name\s*=\s*"?([^">/]+)', m[0])
        titre = re.search(r'title\s*=\s*([^|}]+)', m[0])
        an = re.search(r'(?:date|year)\s*=[^|}]*?((?:19|20)\d\d)', m[0])
        brut = re.sub(r'</?ref[^>]*>|https?://(?:www\.)?|[\[\]{}]', '', m[0]).strip()
        return f"[réf {((titre or nom)[1].strip() if (titre or nom) else brut)[:45]}{' ' + an[1] if an else ''}]"
    t = re.sub(r'<ref[^>]*/>', ref, t)
    t = re.sub(r'<ref.*?</ref>', ref, t)
    t = re.sub(r'\{\{\s*(?:flag|flagicon|flagcountry|flagu|flagdeco|flag\+link|flagicon image)\s*\|([^{}|]*)[^{}]*\}\}', r'\1', t, flags=re.I)
    t = re.sub(r'\{\{\s*air force\s*\|([^{}|]*)[^{}]*\}\}', r'\1 Air Force', t, flags=re.I)
    t = re.sub(r'\{\{\s*navy\s*\|([^{}|]*)[^{}]*\}\}', r'\1 Navy', t, flags=re.I)
    t = re.sub(r'\{\{([A-Z]{3})(?:\|(\d{4})[^{}]*)?\}\}', r'\1', t)
    t = re.sub(r'\[\[(?:File|Image):[^\]]*\]\]', '', t)
    t = re.sub(r'\[\[(?:[^\]|]*\|)?([^\]]*)\]\]', r'\1', t)
    t = re.sub(r"'{2,}|&nbsp;|<br ?/?>|</?small>", ' ', t)
    t = re.sub(r'\s+', ' ', t).strip()
    return t if len(t) <= maxi else t[:maxi] + '…'


def titres(ls: tuple) -> list[tuple[int, int, str]]:
    return [(i, len(m[1]), m[2]) for i, l in enumerate(ls) if (m := re.match(r'^(={2,6})\s*(.+?)\s*\1\s*(?:<!--.*)?$', l))]


def section_utilisateurs(ls: tuple) -> set[int]:
    out, tt = set(), titres(ls)
    for k, (i, niveau, t) in enumerate(tt):
        if i in out or not re.search(r'operator|\busers?\b|^customers', t, re.I) or re.search(r'accident|entry', t, re.I):
            continue
        out |= set(range(i, next((j for j, n, _ in tt[k + 1:] if n <= niveau), len(ls))))
    for k, (i, niveau, t) in enumerate(tt):  # compagnies aériennes et sociétés privées
        if i in out and re.search(r'civil|airline|commercial|private', t, re.I) and not re.search(r'militar|government', t, re.I):
            out -= set(range(i, next((j for j, n, _ in tt[k + 1:] if n <= niveau), len(ls))))
    return out


# ---------------------------------------------------------------- correspondance avec les registres

def cles(*noms: str) -> tuple[set, set]:
    """Désignations codées (« an24 ») et mots distinctifs (« caribou ») d'un avion."""
    codes, mots = set(), set()
    for n in noms:
        n = unicodedata.normalize('NFD', n or '').encode('ascii', 'ignore').decode()
        for m in re.finditer(r'\b([A-Za-z]{1,4})[-. ]?(\d{1,4})(?=[A-Za-z]{0,4}\b|[-/])', n):
            if m[1].lower() not in ('mk', 'no', 'us'):
                codes.add((m[1] + m[2]).lower())
        mots |= {w.lower() for w in re.findall(r'[A-Za-z]{4,}', n) if w.lower() not in MOTS_VIDES}
    return codes, mots


def correspond(designation: str, codes: set, mots: set) -> bool:
    c, m = cles(designation)
    return bool(c & codes) or bool(m & mots)


def abrege(r: tuple) -> str:
    return ' | '.join(x for x in (r[0], f'commande {r[2]}', f'{r[8]} ex.', r[6], f'livrés {r[10]}', r[11] if r[11] != 'New' else '', r[12][:110]) if x)


# ---------------------------------------------------------------- dossiers

def mentions(ls: tuple, hors: set[int], codes: list[str]) -> list[int]:
    """Hors de la section : phrases référencées qui parlent du service dans un des pays."""
    out = []
    for c in codes:
        nom = pays().get(c, {}).get('en', c)
        motif = re.compile(ADJECTIFS.get(c, re.escape(nom[:max(5, len(nom) - 2)])))
        trouve = [i for i, l in enumerate(ls) if i not in hors and len(l) > 80 and not l.startswith(('|', '{', '=', '[[File', '*')) and REF.search(l) and motif.search(l) and SERVICE.search(l)]
        trouve.sort(key=lambda i: -len(re.findall(r'entered (?:\w+ )?service|deliver|retired|withdrawn', ls[i])))
        out += trouve[:3]
    return sorted(set(out))


def pays_cites(textes: list[str]) -> list[str]:
    par_nom = codes_par_nom()
    out = []
    for t in textes:
        for m in re.finditer(r'\{\{\s*(?:flag|flagicon|flagcountry|flagu|air force|navy|army)\s*\|\s*([^|}]+)|\{\{([A-Z]{3})\b', t, re.I):
            c = m[2] if m[2] in pays() else next((k for k, v in CODES_WIKI.items() if m[2] in v.split('|')), None) if m[2] else par_nom.get((m[1] or '').strip())
            if c and c not in out:
                out.append(c)
    return out


def dossier(f: dict, voisines: list[str]) -> str:
    a = article(f)
    ls = lignes(a) if a else ()
    texte = '\n'.join(ls)
    sec = section_utilisateurs(ls)
    li = listes(texte)
    debut = next((i for i, _, _ in titres(ls)), min(len(ls), 60))
    out = [f"FICHE {f['slug']} — {f['name']}",
           f"catalogue : {f['st']}, {f['t']}, constructeur {f['c']}, 1er vol {f['first'] or '?'}, mise en service {f['op'] or '?'}, {f['units'] or '?'} ex., opérateurs saisis {'?' if f['n'] is None else f['n']}",
           f"résumé : {f['desc']}", f"article : {f['wiki']}{'' if a else ' (NON TÉLÉCHARGÉ)'}"]
    if voisines:
        out.append('fiches voisines du catalogue : ' + ', '.join(voisines))
    enc = [i for i in range(debut) if re.match(r'\s*\|\s*(status|primary[ _]user|more[ _]users|introduc\w+|retired|number[ _]built|in[ _]service)\s*=\s*\S', ls[i], re.I)]
    out += ['-- encadré'] + [f'W{i} {propre(ls[i], 300)}' for i in enc] if enc else []
    intro = [i for i in range(debut) if len(ls[i]) > 60 and not re.match(r'\s*[|{!<\[]', ls[i])][:3]
    out += ['-- introduction'] + [f'W{i} {propre(ls[i], 600)}' for i in intro] if intro else []
    out.append('-- section utilisateurs' if sec else '-- section utilisateurs : aucune dans l’article')
    out += [f'W{i} {p}' for i in sorted(sec) if (p := propre(ls[i])) and not re.match(r'^(\{\||\|\}|\{\{(?:div|col|refbegin|end|main|see)|==.*See also)', p, re.I)]
    for k, p in enumerate(li, 1):
        out.append(f'-- liste {k} : {p.stem}')
        fin = next((i for i, _, t in titres(lignes(p)) if re.match(r'references|see also|notes|bibliography|external', t, re.I)), len(lignes(p)))
        out += [f'L{k}.{i} {q}' for i, l in enumerate(lignes(p)[:fin]) if (q := propre(l, 260)) and i > 2 and not re.match(r'^(\{\||\|\}|\||!|\{\{|\[\[File)', q)][:260]
    codes, mots = cles(f['name'], f.get('complet'), a.stem if a else '')
    reg = [(i, r) for i, r in enumerate(sipri()) if correspond(r[6], codes, mots)]
    if reg:
        out.append('-- registre SIPRI (livraisons à l’étranger)')
        out += [f'S{i} {abrege(r)}' for i, r in reg[:260]]
    waf = [(i, r) for i, r in enumerate(annuaire()) if correspond(r[1], codes, mots)]
    if waf:
        out.append('-- annuaire FlightGlobal 2020 (en ligne fin 2019)')
        out += [f'F{i} {c} : {t}, {n} ex.' for i, (c, t, n) in waf[:120]]
    cites = pays_cites([ls[i] for i in sorted(sec)] + ['\n'.join(lignes(p)) for p in li])
    autres = mentions(ls, sec | set(intro), ([f['c']] + [c for c in cites if c != f['c']])[:14])
    if autres:
        out.append('-- ailleurs dans l’article, phrases référencées')
        out += [f'W{i} {propre(ls[i], 520)}' for i in autres[:26]]
    return '\n'.join(out) + '\n'


def catalogue() -> list[dict]:
    return [{**f, 'slug': slug(f['name'])} for f in lire_json(LOTS / 'catalogue.json')]


def faire_dossiers() -> None:
    DOSSIERS.mkdir(parents=True, exist_ok=True)
    cat = catalogue()
    codes = {f['slug']: cles(f['name'])[0] for f in cat}
    for f in cat:
        voisines = [g['name'] for g in cat if g is not f and (codes[g['slug']] & codes[f['slug']] or (g['wiki'] and g['wiki'] == f['wiki']))]
        (DOSSIERS / f"{f['slug']}.txt").write_text(dossier(f, voisines), encoding='utf-8', newline='\n')
    print(f'{len(cat)} dossiers, sans article : {sorted(f["name"] for f in cat if not article(f))}')


# ---------------------------------------------------------------- compilation des lots

NOTES = {
    'RUS': (1990, 1991, 'Union soviétique', "Union soviétique jusqu'en 1991", 'Soviet Union', 'Soviet Union until 1991'),
    'ZWE': (1979, 1980, 'Rhodésie', "Rhodésie jusqu'en 1980", 'Rhodesia', 'Rhodesia until 1980'),
}


def bloc(ls: tuple, i: int) -> str:
    """La ligne citée et ses sous-lignes : la référence est souvent posée sur la dernière."""
    m = re.match(r'\s*([;:*#]+)', ls[i])
    if not m:
        return ls[i]
    out = [ls[i]]
    for l in ls[i + 1:]:
        n = re.match(r'\s*([:*#]+)', l)
        if not n or (m[1][0] != ';' and len(n[1]) <= len(m[1])):
            break
        out.append(l)
    return '\n'.join(out)


def nomme(code: str, texte: str) -> bool:
    noms = [n for n, c in codes_par_nom().items() if c == code]
    motif = '|'.join([re.escape(n) for n in noms] + [rf'\{{\{{(?:{code}|{CODES_WIKI.get(code, code)})\b', rf'\|(?:{code}|{CODES_WIKI.get(code, code)})\b'] + ([ADJECTIFS[code]] if code in ADJECTIFS else [re.escape(n[:max(4, len(n) - 2)]) for n in noms if len(n) > 4]))
    return bool(re.search(motif, texte))


def fenetre(texte: str, code: str, annees: list[int]) -> str:
    """200 caractères du texte d'origine, autour d'une année ou du pays."""
    t = re.sub(r'\s+', ' ', texte).strip()
    if len(t) <= PREUVE_MAX:
        return t
    m = next((m for a in annees if a and (m := re.search(str(a), t))), None) or re.search(ADJECTIFS.get(code) or re.escape(pays()[code]['en'][:5]), t)
    debut = max(0, min((m.start() if m else 0) - 100, len(t) - PREUVE_MAX))
    if debut:
        debut = t.find(' ', debut) + 1
    coupe = t[debut:debut + PREUVE_MAX]
    mots = coupe.rsplit(' ', 1)[0]
    return mots if len(mots) >= PREUVE_MAX // 2 else coupe  # une longue adresse sans espace emporterait tout


def lire_repere(f: dict, repere: str, code: str, annees: list[int]) -> dict:
    """{texte, source, preuve, appui} d'un repère W, L, S ou F ; lève ValueError s'il ne va pas."""
    if m := re.fullmatch(r'([SF])(\d+)', repere):
        table, i = (sipri(), annuaire())[m[1] == 'F'], int(m[2])
        if i >= len(table):
            raise ValueError(f'{repere} inconnu')
        r = table[i]
        c = codes_par_nom().get(r[0]) if m[1] == 'S' else r[0]
        if c != code:
            raise ValueError(f'{repere} concerne {r[0]}')
        ligne = ','.join(r) if m[1] == 'S' else f'{pays()[code]["en"]} : {r[1]}, {r[2]}'
        return {'texte': ligne, 'source': URL_SIPRI if m[1] == 'S' else URL_WAF, 'preuve': ligne[:PREUVE_MAX].strip(), 'appui': 'autre'}
    m = re.fullmatch(r'(?:W|L(\d)\.)(\d+)', repere)
    if not m:
        raise ValueError(f'repère illisible : {repere}')
    a = article(f)
    p = listes('\n'.join(lignes(a)))[int(m[1]) - 1] if m[1] else a
    ls, i = lignes(p), int(m[2])
    if i >= len(ls) or not ls[i].strip():
        raise ValueError(f'{repere} vide')
    texte = bloc(ls, i)
    haut = next((ls[j] for j in range(i, max(0, i - 40), -1) if re.match(r'\s*;|=+', ls[j])), '') if ls[i].lstrip().startswith(('*', ':')) else ''
    if not nomme(code, texte + haut) and not re.match(r'\s*\|', ls[i]):
        raise ValueError(f'{repere} ne nomme pas {code}')
    ligne = next((l for l in texte.split('\n') if REF.search(l)), ls[i])
    url = 'https://en.wikipedia.org/wiki/' + p.stem.replace(' ', '_') if m[1] else f['wiki']
    return {'texte': texte, 'source': url, 'preuve': fenetre(ligne, code, annees), 'appui': 'ref' if REF.search(texte) else 'article'}


def lire_annees(champ: str) -> list[int | None]:
    m = re.fullmatch(r'(\d{4})?-(\d{4})?', champ)
    if not m:
        raise ValueError(f'années illisibles : {champ!r}')
    return [int(x) if x else None for x in m.groups()]


def note_de(code: str, champ: str, f: dict, debut: int | None, fin: int | None) -> dict | None:
    if champ:
        fr, sep, en = champ.partition(' // ')
        if not sep:
            raise ValueError('note : « français // English »')
        return {'fr': fr.strip(), 'en': en.strip()}
    if code in NOTES and (debut or f['first'] or 9999) <= NOTES[code][0]:
        _, bascule, avant, jusque, avant_en, jusque_en = NOTES[code]
        return {'fr': avant, 'en': avant_en} if fin and fin <= bascule else {'fr': jusque, 'en': jusque_en}
    return None


def lire_ligne(f: dict, ligne: str) -> tuple[str, dict]:
    c = [x.strip() for x in ligne.split(' | ')] + [''] * 3
    code, statut, champ, sources = c[0], c[1], c[2], c[3]
    if code not in pays():
        raise ValueError('code pays inconnu')
    if statut not in STATUTS:
        raise ValueError(f'statut {statut!r}')
    debut, fin = annees = lire_annees(champ)
    if sources.startswith('http'):
        if not re.match(r'^https://\S+$', sources):
            raise ValueError('source sans https')
        preuves = [{'texte': c[4], 'source': sources, 'preuve': c[4], 'appui': 'autre'}]
        note = c[5]
        if 'wikipedia.org' in sources:
            raise ValueError('autre article de Wikipédia : citer sa source')
        if not 15 <= len(c[4]) <= PREUVE_MAX:
            raise ValueError(f'extrait de {len(c[4])} caractères (15 à {PREUVE_MAX})')
    else:
        # « W45+S12 » : la première preuve solide est publiée ; « +https… » reste possible en second.
        preuves, note = [lire_repere(f, r, code, annees) for r in sources.split('+')], c[4]
    texte = ' '.join(p['texte'] for p in preuves)
    for a in annees:
        if a and str(a) not in texte:
            raise ValueError(f'{a} absent des preuves citées')
    p = next((p for p in preuves if p['appui'] != 'article'), preuves[0])
    return code, {'statut': STATUTS[statut], 'debut': debut, 'fin': None if statut == 's' else fin, 'note': note_de(code, note, f, debut, fin),
                  'preuve': p['preuve'], 'source': p['source'], 'appui': p['appui']}


def lire_lot(chemin: Path, cat: dict) -> tuple[dict, dict, list[str]]:
    fiches, aucun, pb, slug_f = {}, {}, [], None
    for n, brut in enumerate(chemin.read_text(encoding='utf-8').split('\n'), 1):
        l = brut.strip()
        if not l or l.startswith('#'):
            continue
        try:
            if l.startswith('= '):
                slug_f = l[2:].strip()
                if slug_f not in cat:
                    raise ValueError(f'fiche inconnue : {slug_f}')
                fiches[slug_f] = {'avion': cat[slug_f]['name'], 'article': cat[slug_f]['wiki'], 'pays': {}, 'ecartes': {}, 'remarques': ''}
            elif slug_f not in fiches:
                raise ValueError('ligne hors fiche')
            elif l.startswith('AUCUN | '):
                aucun[slug_f] = l[8:].strip()
            elif l.startswith('x '):
                nom, _, raison = l[2:].partition(' | ')
                fiches[slug_f]['ecartes'][nom.strip()] = raison.strip()
            elif l.startswith('! '):
                fiches[slug_f]['remarques'] = (fiches[slug_f]['remarques'] + ' ' + l[2:]).strip()
            else:
                code, ligne = lire_ligne(cat[slug_f], l)
                if code in fiches[slug_f]['pays']:
                    raise ValueError(f'{code} en double')
                fiches[slug_f]['pays'][code] = ligne
        except ValueError as e:
            pb.append(f'{chemin.name}:{n} [{slug_f}] {l[:60]} → {e}')
    for s, f in fiches.items():
        if not f['pays'] and s not in aucun:
            pb.append(f'{chemin.name} [{s}] ni pays ni AUCUN')
        if f['pays'] and s in aucun:
            pb.append(f'{chemin.name} [{s}] AUCUN avec des pays')
    return fiches, aucun, pb


def compiler(chemins: list[Path], ecrire: bool) -> int:
    cat = {f['slug']: f for f in catalogue()}
    fiches, aucun, pb = {}, {}, []
    for c in chemins:
        f, a, p = lire_lot(c, cat)
        pb += p + [f'{s} : déjà dans un autre lot' for s in f if s in fiches]
        fiches |= f
        aucun |= a
    lignes_ = [l for f in fiches.values() for l in f['pays'].values()]
    faibles = [f'{s} {c}' for s, f in fiches.items() for c, l in f['pays'].items() if l['appui'] == 'article']
    print(f"{len(fiches)} fiches ({len(aucun)} sans utilisateur), {len(lignes_)} pays : "
          + ', '.join(f"{sum(l['appui'] == a for l in lignes_)} {a}" for a in ('ref', 'autre', 'article')))
    if faibles:
        print('sans preuve solide :', ', '.join(faibles))
    if pb:
        print('PROBLÈMES :\n  ' + '\n  '.join(pb))
        return 1
    if ecrire:
        noms = {pays()[c]['en']: pays()[c]['fr'] for c in pays()}
        for s, f in fiches.items():
            for c in [c for c, l in f['pays'].items() if l['appui'] == 'article']:
                del f['pays'][c]
                f['ecartes'][pays()[c]['fr']] = "à confirmer : cité sans référence par l'article, aucune autre source trouvée"
            f['ecartes'] = {noms.get(k, k): v for k, v in f['ecartes'].items()}
            if f['pays']:
                (SRC / f'{s}.json').write_text(json.dumps({**f, 'pays': dict(sorted(f['pays'].items()))}, ensure_ascii=False, indent=1) + '\n', encoding='utf-8', newline='\n')
        connu = lire_json(SRC / 'aucun.json') if (SRC / 'aucun.json').exists() else {}
        connu |= {cat[s]['name']: r for s, r in aucun.items()} | {f['avion']: 'aucun utilisateur confirmé' for s, f in fiches.items() if not f['pays'] and s not in aucun}
        (SRC / 'aucun.json').write_text(json.dumps(dict(sorted(connu.items())), ensure_ascii=False, indent=1) + '\n', encoding='utf-8', newline='\n')
    return 0


def main() -> int:
    sys.stdout.reconfigure(encoding='utf-8')
    if sys.argv[1:2] == ['dossiers']:
        faire_dossiers()
        return 0
    if sys.argv[1:2] == ['compiler']:
        return compiler([Path(a) for a in sys.argv[2:] if not a.startswith('--')], '--ecrire' in sys.argv)
    print(__doc__)
    return 1


if __name__ == '__main__':
    sys.exit(main())
