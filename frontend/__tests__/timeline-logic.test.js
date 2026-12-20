/**
 * Tests unitaires — frontend/js/timeline/{util,era,data,render,conflicts,sheet}.js
 * Fonctions pures de la frise horizontale : langue, traduction avec repli,
 * dates, sélection des appareils marquants, années d'une décennie, conflits
 * en cours, filtres « par nation » / « par type », pastilles, couloirs des
 * bandes de conflits, aplatissement des années du tiroir.
 */
global.escapeHtml = (s) => String(s == null ? '' : s).replace(/[&<>"']/g, c => ({
  '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;',
}[c]));
const fakeT = (key) => key;
const I18N = { currentLang: 'fr', t: fakeT, isLoaded: true };
window.i18n = I18N;
window.VH = { shared: { picture: {}, buildDetailsPath: (id) => `/details/${id}` } };

const util = require('../js/timeline/util');
const era = require('../js/timeline/era');
const data = require('../js/timeline/data');
const render = require('../js/timeline/render');
const conflicts = require('../js/timeline/conflicts');
const sheet = require('../js/timeline/sheet');

afterEach(() => {
  window.i18n = I18N;
  I18N.currentLang = 'fr';
  I18N.t = fakeT;
  I18N.isLoaded = true;
  delete window.matchMedia;
  delete global.auth;
  jest.useRealTimers();
  jest.restoreAllMocks();
  document.body.innerHTML = '';
});

/* ---------------------------------------------------------------------- */
/* util                                                                    */
/* ---------------------------------------------------------------------- */

describe('util : mouvement et défilement', () => {
  test('prefersReducedMotion : faux sans matchMedia, sinon la valeur de la requête', () => {
    expect(util.prefersReducedMotion()).toBe(false);
    window.matchMedia = jest.fn(() => ({ matches: true }));
    expect(util.prefersReducedMotion()).toBe(true);
    expect(util.scrollBehavior()).toBe('auto');
    window.matchMedia = jest.fn(() => ({ matches: false }));
    expect(util.scrollBehavior()).toBe('smooth');
  });

  test('scrollOffset : valeur par défaut sans barre, ou barre sans hauteur', () => {
    expect(util.scrollOffset()).toBe(util.SCROLL_OFFSET);
    document.body.innerHTML = '<div id="tl-ruler"></div>';
    expect(util.scrollOffset()).toBe(util.SCROLL_OFFSET);
  });

  test('scrollOffset : top + hauteur + 12 quand la barre est mesurable', () => {
    document.body.innerHTML = '<div id="tl-ruler"></div>';
    const bar = document.getElementById('tl-ruler');
    jest.spyOn(bar, 'getBoundingClientRect').mockReturnValue({ height: 40 });
    jest.spyOn(window, 'getComputedStyle').mockReturnValue({ top: '60px' });
    expect(util.scrollOffset()).toBe(112);
  });

  test('scrollOffset : top illisible (auto) → valeur par défaut', () => {
    document.body.innerHTML = '<div id="tl-ruler"></div>';
    const bar = document.getElementById('tl-ruler');
    jest.spyOn(bar, 'getBoundingClientRect').mockReturnValue({ height: 40 });
    jest.spyOn(window, 'getComputedStyle').mockReturnValue({ top: 'auto' });
    expect(util.scrollOffset()).toBe(util.SCROLL_OFFSET);
  });

  test('scrollToElement défile vers l\'élément moins le décalage', () => {
    const target = document.createElement('div');
    jest.spyOn(target, 'getBoundingClientRect').mockReturnValue({ top: 500 });
    window.scrollTo = jest.fn();
    window.pageYOffset = 100;
    util.scrollToElement(target);
    expect(window.scrollTo).toHaveBeenCalledWith({ top: 500 + 100 - util.SCROLL_OFFSET, behavior: 'smooth' });
  });

  test('onScrollFrame : un appel par image, même si plusieurs défilements', () => {
    const frames = [];
    jest.spyOn(window, 'requestAnimationFrame').mockImplementation(cb => { frames.push(cb); return 1; });
    const fn = jest.fn();
    util.onScrollFrame(fn);
    window.dispatchEvent(new window.Event('scroll'));
    window.dispatchEvent(new window.Event('scroll'));
    expect(frames).toHaveLength(1);
    frames[0]();
    expect(fn).toHaveBeenCalledTimes(1);
    window.dispatchEvent(new window.Event('scroll'));
    expect(frames).toHaveLength(2);
  });
});

describe('util : langue et traduction', () => {
  test('currentLang : repli sur fr', () => {
    expect(util.currentLang()).toBe('fr');
    I18N.currentLang = 'en';
    expect(util.currentLang()).toBe('en');
    window.i18n = undefined;
    expect(util.currentLang()).toBe('fr');
  });

  test('t : traduction trouvée, clé renvoyée → repli, sans repli → clé', () => {
    I18N.t = jest.fn((key, params) => (key === 'a.b' ? `ok ${params ? params.n : ''}` : key));
    expect(util.t('a.b', 'repli', { n: 3 })).toBe('ok 3');
    expect(util.t('x.y', 'repli')).toBe('repli');
    expect(util.t('x.y')).toBe('x.y');
  });

  test('t : sans i18n ou sans fonction t, repli ou clé', () => {
    window.i18n = undefined;
    expect(util.t('k', 'r')).toBe('r');
    window.i18n = {};
    expect(util.t('k')).toBe('k');
  });

  test('whenI18nReady : résout aussitôt si chargé ou absent', async () => {
    await expect(util.whenI18nReady()).resolves.toBeUndefined();
    window.i18n = undefined;
    await expect(util.whenI18nReady()).resolves.toBeUndefined();
  });

  test('whenI18nReady : attend le chargement, puis résout', async () => {
    jest.useFakeTimers();
    I18N.isLoaded = false;
    let done = false;
    const p = util.whenI18nReady().then(() => { done = true; });
    await jest.advanceTimersByTimeAsync(50);
    expect(done).toBe(false);
    I18N.isLoaded = true;
    await jest.advanceTimersByTimeAsync(50);
    await p;
    expect(done).toBe(true);
  });

  test('whenI18nReady : abandonne au bout du délai', async () => {
    jest.useFakeTimers();
    I18N.isLoaded = false;
    let done = false;
    const p = util.whenI18nReady(100).then(() => { done = true; });
    await jest.advanceTimersByTimeAsync(200);
    await p;
    expect(done).toBe(true);
  });

  test('localized : langue courante, puis fr, puis champ nu, puis vide', () => {
    const obj = { title_fr: 'Titre', title_en: 'Title', title: 'Nu' };
    expect(util.localized(obj, 'title')).toBe('Titre');
    I18N.currentLang = 'en';
    expect(util.localized(obj, 'title')).toBe('Title');
    expect(util.localized({ title_fr: 'Titre' }, 'title')).toBe('Titre');
    expect(util.localized({ title: 'Nu' }, 'title')).toBe('Nu');
    expect(util.localized({}, 'title')).toBe('');
  });

  test('localName : variante anglaise seulement en anglais', () => {
    const o = { name: 'Sabre', name_en: 'Sabre EN', country_name: 'États-Unis', country_name_en: 'United States' };
    expect(util.localName(o)).toBe('Sabre');
    I18N.currentLang = 'en';
    expect(util.localName(o)).toBe('Sabre EN');
    expect(util.localName(o, 'country_name')).toBe('United States');
    expect(util.localName({ name: 'X' })).toBe('X');
    expect(util.localName({})).toBe('');
  });
});

describe('util : dates et éléments', () => {
  test('fmtDate : fr, en, vide', () => {
    expect(util.fmtDate('1950-06-25')).toMatch(/25 juin 1950/);
    I18N.currentLang = 'en';
    expect(util.fmtDate('1950-06-25')).toMatch(/June 25, 1950/);
    expect(util.fmtDate('')).toBe('');
  });

  test('fmtDate : repli ISO si le formatage lève', () => {
    jest.spyOn(Date.prototype, 'toLocaleDateString').mockImplementation(() => { throw new RangeError('x'); });
    expect(util.fmtDate('1950-06-25')).toBe('1950-06-25');
  });

  test('yearOf et currentYear', () => {
    expect(util.yearOf('1950-06-25')).toBe(1950);
    expect(util.yearOf(1953)).toBe(1953);
    expect(util.yearOf('')).toBeNull();
    expect(util.yearOf(null)).toBeNull();
    expect(util.yearOf('abcd')).toBeNull();
    expect(util.currentYear()).toBe(new Date().getFullYear());
  });

  test('el : classe et texte, jamais de HTML interprété', () => {
    const a = util.el('p', 'c', '<b>x</b>');
    expect(a.className).toBe('c');
    expect(a.textContent).toBe('<b>x</b>');
    expect(a.children).toHaveLength(0);
    const b = util.el('p');
    expect(b.className).toBe('');
    expect(b.textContent).toBe('');
    expect(util.el('p', '', 0).textContent).toBe('0');
    expect(util.el('p', '', null).textContent).toBe('');
  });

  test('thumb : sources AVIF/WebP si l\'aide existe', () => {
    window.VH.shared.picture.getThumbSources = jest.fn(() => ({ avif: 'a.avif', webp: 'a.webp', fallback: 'a.jpg' }));
    const pic = util.thumb('/a.jpg', 64, 43);
    const sources = pic.querySelectorAll('source');
    expect(sources).toHaveLength(2);
    expect(sources[0].type).toBe('image/avif');
    expect(sources[1].srcset).toContain('a.webp');
    const img = pic.querySelector('img');
    expect(img.getAttribute('src')).toBe('a.jpg');
    expect(img.width).toBe(64);
    expect(img.height).toBe(43);
    expect(img.alt).toBe('');
    expect(img.loading).toBe('lazy');
  });

  test('thumb : sans aide ou sans sources, l\'image brute', () => {
    delete window.VH.shared.picture.getThumbSources;
    expect(util.thumb('/b.jpg', 1, 1).querySelector('img').getAttribute('src')).toBe('/b.jpg');
    window.VH.shared.picture.getThumbSources = () => null;
    const pic = util.thumb('/c.jpg', 1, 1);
    expect(pic.querySelectorAll('source')).toHaveLength(0);
    expect(pic.querySelector('img').getAttribute('src')).toBe('/c.jpg');
    delete window.VH.shared.picture.getThumbSources;
  });

  test('escapeAttr échappe les cinq caractères et tolère le vide', () => {
    expect(util.escapeAttr('<a href="x" b=\'y\'>&')).toBe('&lt;a href=&quot;x&quot; b=&#39;y&#39;&gt;&amp;');
    expect(util.escapeAttr(null)).toBe('');
  });
});

/* ---------------------------------------------------------------------- */
/* era                                                                     */
/* ---------------------------------------------------------------------- */

describe('era.getEra', () => {
  test('textes vides tant que i18n renvoie les clés', () => {
    expect(era.getEra(1950)).toEqual({ label: '', title: '', narrative: '' });
  });

  test('lit les trois clés de la décennie', () => {
    I18N.t = (key) => `T:${key}`;
    expect(era.getEra(1960)).toEqual({
      label: 'T:timeline.era_1960_label2',
      title: 'T:timeline.era_1960_title2',
      narrative: 'T:timeline.era_1960_narrative',
    });
  });
});

/* ---------------------------------------------------------------------- */
/* data                                                                    */
/* ---------------------------------------------------------------------- */

const plane = (id, extra = {}) => ({
  id, name: `A${id}`, year: 1960, year_source: 'service', status: 'En service', units_built: null,
  country_name: 'URSS', country_name_en: 'USSR', type_name: 'Chasseur', type_name_en: 'Fighter', ...extra,
});

describe('data : chargement et totaux', () => {
  test('keepNonEmpty écarte les décennies sans événement ni appareil', () => {
    const out = data.keepNonEmpty([
      { decade: 1940 }, { decade: 1950, events: [{}] }, { decade: 1960, aircraft: [{}] },
      { decade: 1970, events: [], aircraft: [] },
    ]);
    expect(out.map(d => d.decade)).toEqual([1950, 1960]);
  });

  test('loadTimeline : décennies filtrées et conflits', async () => {
    global.auth = { fetchWithTimeout: jest.fn().mockResolvedValue({
      ok: true,
      json: async () => ({ decades: [{ decade: 1950, events: [{}] }, { decade: 1960 }], wars: [{ slug: 'a' }] }),
    }) };
    const out = await data.loadTimeline();
    expect(out.decades).toHaveLength(1);
    expect(out.wars).toEqual([{ slug: 'a' }]);
    expect(global.auth.fetchWithTimeout).toHaveBeenCalledWith('/api/timeline');
  });

  test('loadTimeline : charge utile invalide → listes vides', async () => {
    global.auth = { fetchWithTimeout: jest.fn().mockResolvedValue({ ok: true, json: async () => ({ decades: 'x', wars: null }) }) };
    expect(await data.loadTimeline()).toEqual({ decades: [], wars: [] });
  });

  test('loadTimeline : réponse en erreur → exception', async () => {
    global.auth = { fetchWithTimeout: jest.fn().mockResolvedValue({ ok: false, status: 503 }) };
    await expect(data.loadTimeline()).rejects.toThrow('503');
  });

  test('countTotals', () => {
    const decades = [{ events: [1, 2], aircraft: [1] }, { aircraft: [1, 2, 3] }, {}];
    expect(data.countTotals(decades, [1, 2])).toEqual({ events: 2, aircraft: 4, wars: 2, decades: 3 });
    expect(data.countTotals([]).wars).toBe(0);
  });
});

describe('data : appareils marquants', () => {
  test('splitAircraft : d\'abord les appareils d\'un événement, puis les plus produits', () => {
    const bucket = {
      events: [{ airplane: { id: 3 } }, { airplane: { id: 3 } }, { airplane: { id: 99 } }, {}],
      aircraft: [
        plane(1, { units_built: 100, year: 1962 }),
        plane(2, { units_built: 5000, year: 1965 }),
        plane(3, { units_built: 1, year: 1958 }),
        plane(4, { units_built: null }),
        plane(5, { units_built: 0 }),
        plane(6, { units_built: 100, year: 1961 }),
      ],
    };
    const { featured, others } = data.splitAircraft(bucket, 3);
    expect(featured.map(a => a.id)).toEqual([2, 3, 6]);
    expect(others.map(a => a.id)).toEqual([1, 4, 5]);
  });

  test('splitAircraft : plafond FEATURED_MAX et bucket vide', () => {
    const aircraft = Array.from({ length: 12 }, (_, i) => plane(i + 1, { units_built: i + 1 }));
    expect(data.splitAircraft({ aircraft }).featured).toHaveLength(data.FEATURED_MAX);
    expect(data.splitAircraft({})).toEqual({ featured: [], others: [] });
  });

  test('splitAircraft : le plafond s\'applique aussi aux appareils d\'événements', () => {
    const aircraft = [plane(1), plane(2)];
    const events = [{ airplane: { id: 1 } }, { airplane: { id: 2 } }];
    expect(data.splitAircraft({ aircraft, events }, 1).featured.map(a => a.id)).toEqual([1]);
  });

  test('groupByYear : trié par année croissante', () => {
    const out = data.groupByYear([plane(1, { year: 1962 }), plane(2, { year: 1955 }), plane(3, { year: 1962 })]);
    expect(out.map(g => g.year)).toEqual([1955, 1962]);
    expect(out[1].aircraft.map(a => a.id)).toEqual([1, 3]);
  });

  test('warsOfDecade : filtre par décennie, tri par début puis par nom', () => {
    const wars = [
      { name: 'B', start_year: 1955, era_decade: 1950 },
      { name: 'A', start_year: 1955, era_decade: 1950 },
      { name: 'C', start_year: 1951, era_decade: 1950 },
      { name: 'D', start_year: 1961, era_decade: 1960 },
    ];
    expect(data.warsOfDecade(wars, 1950).map(w => w.name)).toEqual(['C', 'A', 'B']);
  });
});

describe('data : années de la frise', () => {
  test('decadeYears : axe continu de 1945 à décennie + 9', () => {
    const years = data.decadeYears({ decade: 1940, events: [], aircraft: [] }, 2026);
    expect(years.map(y => y.year)).toEqual([1945, 1946, 1947, 1948, 1949]);
    expect(years.every(y => y.events.length === 0 && y.aircraft.length === 0)).toBe(true);
  });

  test('decadeYears : la décennie en cours s\'arrête à l\'année en cours', () => {
    const years = data.decadeYears({ decade: 2020 }, 2023);
    expect(years.map(y => y.year)).toEqual([2020, 2021, 2022, 2023]);
  });

  test('decadeYears : ajoute les années antérieures à 1945 qui portent un appareil ou un événement', () => {
    const bucket = {
      decade: 1940,
      aircraft: [plane(1, { year: 1942 }), plane(2, { year: 1943 }), plane(3, { year: NaN }), plane(4, { year: 1947 })],
      events: [{ event_date: '1944-05-01' }, { event_date: null }, { event_date: 'zz' }],
    };
    const years = data.decadeYears(bucket, 2026);
    expect(years.map(y => y.year)).toEqual([1942, 1943, 1944, 1945, 1946, 1947, 1948, 1949]);
    expect(years.find(y => y.year === 1944).events).toHaveLength(1);
    expect(years.find(y => y.year === 1947).aircraft.map(a => a.id)).toEqual([4]);
  });

  test('decadeYears : `featured` n\'est que le sous-ensemble des appareils marquants', () => {
    const aircraft = Array.from({ length: 10 }, (_, i) => plane(i + 1, { year: 1950, units_built: 10 - i }));
    const y1950 = data.decadeYears({ decade: 1950, aircraft, events: [] }, 2026).find(y => y.year === 1950);
    expect(y1950.aircraft).toHaveLength(10);
    expect(y1950.featured.map(a => a.id)).toEqual([1, 2, 3, 4, 5, 6, 7, 8]);
  });

  test('warsActiveIn : en cours pendant l\'année, sans fin = jusqu\'à endYear', () => {
    const wars = [
      { name: 'B', start_year: 1950, end_year: 1953 },
      { name: 'A', start_year: 1950, end_year: null },
      { name: 'C', start_year: 1952, end_year: 1952 },
      { name: 'D', start_year: null, end_year: 1960 },
      { name: 'E', start_year: 1960, end_year: 1970 },
    ];
    expect(data.warsActiveIn(wars, 1952, 2026).map(w => w.name)).toEqual(['A', 'B', 'C']);
    expect(data.warsActiveIn(wars, 2020, 2026).map(w => w.name)).toEqual(['A']);
    expect(data.warsActiveIn(wars, 2020, 2010)).toEqual([]);
    expect(data.warsActiveIn(wars, 1945, 2026)).toEqual([]);
  });

  test('maxPerYear : année la plus fournie, 0 sans appareil', () => {
    const decades = [
      { aircraft: [plane(1, { year: 1950 }), plane(2, { year: 1950 }), plane(3, { year: 1951 })] },
      { aircraft: [plane(4, { year: 1960 })] },
      {},
    ];
    expect(data.maxPerYear(decades)).toBe(2);
    expect(data.maxPerYear([])).toBe(0);
  });
});

describe('data : filtres', () => {
  const decades = [
    { decade: 1950, events: [{ kind: 'war' }], aircraft: [
      plane(1, { country_name: 'France', country_name_en: 'France', type_name: 'Chasseur', type_name_en: 'Fighter' }),
      plane(2, { country_name: 'URSS', country_name_en: 'USSR', type_name: 'Bombardier', type_name_en: 'Bomber' }),
    ] },
    { decade: 1960, aircraft: [plane(3, { country_name: 'France', country_name_en: 'France', type_name: 'Bombardier', type_name_en: 'Bomber' })] },
    { decade: 1970 },
  ];

  test('isLensActive / matchesLens', () => {
    expect(data.isLensActive(null)).toBe(false);
    expect(data.isLensActive(data.EMPTY_LENS)).toBe(false);
    expect(data.isLensActive({ nation: 'France' })).toBe(true);
    expect(data.isLensActive({ type: 'X' })).toBe(true);
    const a = plane(1, { country_name: 'France', type_name: 'Chasseur' });
    expect(data.matchesLens(a, null)).toBe(true);
    expect(data.matchesLens(a, { nation: 'France', type: 'Chasseur' })).toBe(true);
    expect(data.matchesLens(a, { nation: 'URSS' })).toBe(false);
    expect(data.matchesLens(a, { type: 'Bombardier' })).toBe(false);
  });

  test('applyLens : sans filtre, données inchangées (même référence)', () => {
    const wars = [{ aircraft_ids: [1] }];
    const out = data.applyLens(decades, wars, data.EMPTY_LENS);
    expect(out.decades).toBe(decades);
    expect(out.wars).toBe(wars);
  });

  test('applyLens : garde les événements, filtre les appareils et les conflits', () => {
    const wars = [{ slug: 'a', aircraft_ids: [1, 2] }, { slug: 'b', aircraft_ids: [2] }, { slug: 'c' }];
    const out = data.applyLens(decades, wars, { nation: 'France', type: null });
    expect(out.decades[0].events).toEqual([{ kind: 'war' }]);
    expect(out.decades[0].aircraft.map(a => a.id)).toEqual([1]);
    expect(out.decades[2].aircraft).toEqual([]);
    expect(out.wars).toEqual([{ slug: 'a', aircraft_ids: [1, 2], lens_count: 1 }]);
    expect(decades[0].aircraft).toHaveLength(2);
  });

  test('lensOptions : comptes, libellés par langue, tri', () => {
    const fr = data.lensOptions(decades, 'fr');
    expect(fr.nations).toEqual([
      { value: 'France', label: 'France', count: 2 },
      { value: 'URSS', label: 'URSS', count: 1 },
    ]);
    expect(fr.types.map(o => o.value)).toEqual(['Bombardier', 'Chasseur']);
    const en = data.lensOptions(decades, 'en');
    expect(en.types.map(o => o.label)).toEqual(['Bomber', 'Fighter']);
    expect(en.nations.find(o => o.value === 'URSS').label).toBe('USSR');
    const bare = data.lensOptions([{ aircraft: [plane(9, { country_name: 'Chine', country_name_en: undefined, type_name: null })] }], 'en');
    expect(bare.nations[0].label).toBe('Chine');
    expect(bare.types).toEqual([]);
    expect(data.lensOptions([{}]).nations).toEqual([]);
  });

  test('readLens : valeurs connues seulement', () => {
    const options = data.lensOptions(decades);
    expect(data.readLens('?nation=France&type=Bombardier', options)).toEqual({ nation: 'France', type: 'Bombardier' });
    expect(data.readLens('?nation=Atlantide&type=', options)).toEqual({ nation: null, type: null });
    expect(data.readLens(undefined, options)).toEqual({ nation: null, type: null });
  });

  test('lensQuery et hangarUrl', () => {
    expect(data.lensQuery(null)).toBe('');
    expect(data.lensQuery({ nation: 'États-Unis', type: 'Chasseur' })).toBe('nation=%C3%89tats-Unis&type=Chasseur');
    expect(data.lensQuery({ nation: null, type: 'X' })).toBe('type=X');
    expect(data.hangarUrl(1950, null)).toBe('/hangar?decade=1950');
    expect(data.hangarUrl(1950, { nation: 'France', type: 'Chasseur' })).toBe('/hangar?decade=1950&country=France&type=Chasseur');
  });
});

/* ---------------------------------------------------------------------- */
/* render : fonctions pures                                                */
/* ---------------------------------------------------------------------- */

describe('render : pastilles, pluriels, années de conflit', () => {
  test('aircraftTag : seulement pour un appareil placé à son premier vol', () => {
    expect(render.aircraftTag({ year_source: 'service' })).toBe('');
    expect(render.aircraftTag({ year_source: 'first_flight', status: 'Annulé' })).toBe('Annulé');
    expect(render.aircraftTag({ year_source: 'first_flight', status: 'En développement' })).toBe('En développement');
    expect(render.aircraftTag({ year_source: 'first_flight', status: 'En service' })).toBe('1er vol');
  });

  test('aircraftTag : traduit via i18n quand disponible', () => {
    I18N.t = (key) => (key === 'timeline.tag_first_flight' ? 'First flight' : key);
    expect(render.aircraftTag({ year_source: 'first_flight' })).toBe('First flight');
  });

  test('plural : singulier pour 1, pluriel sinon, interpolation de {n}', () => {
    expect(render.plural(1, 'year_aircraft', 'appareil', 'appareils')).toBe('appareil');
    expect(render.plural(0, 'year_aircraft', 'appareil', 'appareils')).toBe('appareils');
    expect(render.plural(5, 'year_aircraft', 'appareil', 'appareils')).toBe('appareils');
    I18N.t = jest.fn((key, p) => (key === 'timeline.year_events_other' ? `${p.n} events` : key));
    expect(render.plural(4, 'year_events', 'x', 'y')).toBe('4 events');
    expect(I18N.t).toHaveBeenCalledWith('timeline.year_events_other', { n: '4' });
  });

  test('warYears : en cours, d\'une seule année, plage', () => {
    expect(render.warYears({ start_year: 2014, end_year: null })).toBe('2014–');
    expect(render.warYears({ start_year: 1991, end_year: 1991 })).toBe('1991');
    expect(render.warYears({ start_year: 1950, end_year: 1953 })).toBe('1950–1953');
  });
});

/* ---------------------------------------------------------------------- */
/* conflicts : fonctions pures                                             */
/* ---------------------------------------------------------------------- */

describe('conflicts : couloirs et étendues', () => {
  test('packLanes : premier couloir libre, écart minimal respecté', () => {
    const items = [
      { id: 'c', left: 50, right: 200 },
      { id: 'a', left: 0, right: 100 },
      { id: 'b', left: 112, right: 300 },
      { id: 'd', left: 111, right: 130 },
    ];
    const { placed, lanes } = conflicts.packLanes(items);
    const lane = Object.fromEntries(placed.map(p => [p.id, p.lane]));
    expect(lane).toEqual({ a: 0, c: 1, b: 0, d: 2 });
    expect(lanes).toBe(3);
    expect(items[0].lane).toBeUndefined();
  });

  test('packLanes : à égalité de départ, la plus longue d\'abord ; écart personnalisé', () => {
    const { placed } = conflicts.packLanes([{ id: 's', left: 0, right: 10 }, { id: 'l', left: 0, right: 50 }]);
    expect(placed.map(p => p.id)).toEqual(['l', 's']);
    expect(conflicts.packLanes([{ left: 0, right: 10 }, { left: 10, right: 20 }], 0).lanes).toBe(1);
    expect(conflicts.packLanes([{ left: 0, right: 10 }, { left: 10, right: 20 }]).lanes).toBe(2);
    expect(conflicts.packLanes([])).toEqual({ placed: [], lanes: 0 });
  });

  const cols = [
    { year: 1950, left: 0, right: 100 },
    { year: 1951, left: 100, right: 220 },
    { year: 1955, left: 220, right: 300 },
  ];

  test('column : première année ≥ ou dernière année ≤', () => {
    expect(conflicts.column(cols, 1951, false).year).toBe(1951);
    expect(conflicts.column(cols, 1952, false).year).toBe(1955);
    expect(conflicts.column(cols, 1960, false)).toBeNull();
    expect(conflicts.column(cols, 1954, true).year).toBe(1951);
    expect(conflicts.column(cols, 1955, true).year).toBe(1955);
    expect(conflicts.column(cols, 1940, true)).toBeNull();
  });

  test('spans : étendue en pixels, conflit en cours jusqu\'à endYear, hors frise écartés', () => {
    const wars = [
      { slug: 'ok', start_year: 1950, end_year: 1951 },
      { slug: 'open', start_year: 1951, end_year: null },
      { slug: 'nostart', start_year: null, end_year: 1951 },
      { slug: 'late', start_year: 1990, end_year: 1991 },
      { slug: 'early', start_year: 1930, end_year: 1940 },
      { slug: 'gap', start_year: 1952, end_year: 1953 },
    ];
    const out = conflicts.spans(wars, cols, 1955);
    expect(out.map(s => [s.war.slug, s.left, s.right])).toEqual([
      ['ok', 0, 220],
      ['open', 100, 300],
    ]);
  });
});

/* ---------------------------------------------------------------------- */
/* sheet : aplatissement et voisinage                                      */
/* ---------------------------------------------------------------------- */

describe('sheet : flatten et neighbour', () => {
  const decades = [
    { decade: 1940, events: [], aircraft: [plane(1, { year: 1946 })] },
    { decade: 1950, events: [{ event_date: '1952-01-01' }], aircraft: [plane(2, { year: 1955 })] },
  ];

  afterEach(() => sheet._reset());

  test('flatten : toutes les années, avec leur décennie', () => {
    const flat = sheet.flatten(decades);
    const y1946 = flat.find(y => y.year === 1946);
    expect(y1946.decade).toBe(1940);
    expect(y1946.aircraft.map(a => a.id)).toEqual([1]);
    expect(flat.find(y => y.year === 1952).decade).toBe(1950);
    expect(flat.find(y => y.year === 1952).events).toHaveLength(1);
    expect(flat.find(y => y.year === 1949).decade).toBe(1940);
    expect(sheet.flatten([])).toEqual([]);
  });

  test('neighbour : saute les années vides, null aux extrémités', () => {
    sheet.update(decades, [], null);
    expect(sheet.neighbour(1946, 1).year).toBe(1952);
    expect(sheet.neighbour(1952, 1).year).toBe(1955);
    expect(sheet.neighbour(1955, -1).year).toBe(1952);
    expect(sheet.neighbour(1952, -1).year).toBe(1946);
    expect(sheet.neighbour(1946, -1)).toBeNull();
    expect(sheet.neighbour(1955, 1)).toBeNull();
  });

  test('neighbour : année inconnue ou aucune donnée', () => {
    expect(sheet.neighbour(1950, 1)).toBeNull();
    expect(sheet.neighbour(1950, -1)).toBeNull();
  });

  test('open / close sans tiroir dans la page : sans effet', () => {
    sheet.update(decades, undefined, undefined);
    expect(sheet.open(1946)).toBe(false);
    expect(() => sheet.close()).not.toThrow();
  });
});
