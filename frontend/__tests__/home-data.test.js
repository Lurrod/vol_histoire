/**
 * Tests — VH.home.data (js/home/home-data.js) : formatage, textes, chargement
 * des deux requêtes de l'accueil et attente des traductions.
 */

const NBSP = String.fromCharCode(0x00a0);
const NARROW_NBSP = String.fromCharCode(0x202f);

function load() {
  jest.resetModules();
  window.VH = {};
  return require('../js/home/home-data');
}

beforeEach(() => {
  window.i18n = { currentLang: 'fr', isLoaded: true, t: jest.fn((key, params) => key + (params ? JSON.stringify(params) : '')) };
  delete global.auth;
  document.documentElement.lang = 'fr';
});

afterEach(() => {
  jest.useRealTimers();
  delete window.i18n;
  delete global.auth;
});

describe('home-data — fmt', () => {
  test('espace insécable U+00A0 entre les milliers, jamais U+202F', () => {
    const { fmt } = load();
    const out = fmt(1234567);
    expect(out).toBe('1' + NBSP + '234' + NBSP + '567');
    expect(out).not.toContain(NARROW_NBSP);
  });

  test('décimales demandées, arrondies', () => {
    const { fmt } = load();
    expect(fmt(3.14159, 2)).toBe('3,14');
    expect(fmt(3.9)).toBe('4');
  });

  test('suit la langue de la page (en : virgule des milliers)', () => {
    window.i18n.currentLang = 'en';
    const { fmt } = load();
    expect(fmt(1234.5, 1)).toBe('1,234.5');
  });

  test('valeur manquante ou non numérique : chaîne vide', () => {
    const { fmt } = load();
    expect(fmt(null)).toBe('');
    expect(fmt(undefined)).toBe('');
    expect(fmt('')).toBe('');
    expect(fmt('abc')).toBe('');
    expect(fmt(Infinity)).toBe('');
  });

  test('zéro est une valeur valide', () => {
    expect(load().fmt(0)).toBe('0');
  });

  test('langue invalide : repli sur la valeur brute', () => {
    window.i18n.currentLang = 'pas une langue !';
    expect(load().fmt(1500)).toBe('1500');
  });
});

describe('home-data — lang', () => {
  test('i18n.currentLang d\'abord', () => {
    window.i18n.currentLang = 'en';
    expect(load().lang()).toBe('en');
  });

  test('sinon l\'attribut lang de <html>', () => {
    delete window.i18n;
    document.documentElement.lang = 'en';
    expect(load().lang()).toBe('en');
  });

  test('sinon français', () => {
    delete window.i18n;
    document.documentElement.lang = '';
    expect(load().lang()).toBe('fr');
  });
});

describe('home-data — t, el', () => {
  test('t délègue à i18n et rend la clé sans i18n', () => {
    const { t } = load();
    expect(t('a.b', { n: 1 })).toBe('a.b{"n":1}');
    delete window.i18n;
    expect(t('a.b')).toBe('a.b');
    window.i18n = {};
    expect(t('a.b')).toBe('a.b');
  });

  test('el crée un élément, ne l\'interprète jamais comme du HTML', () => {
    const { el } = load();
    const node = el('p', 'x y', '<b>gras</b>');
    expect(node.tagName).toBe('P');
    expect(node.className).toBe('x y');
    expect(node.textContent).toBe('<b>gras</b>');
    expect(node.children).toHaveLength(0);
  });

  test('el sans classe ni texte ; 0 est écrit', () => {
    const { el } = load();
    const bare = el('li');
    expect(bare.className).toBe('');
    expect(bare.textContent).toBe('');
    expect(el('span', '', 0).textContent).toBe('0');
    expect(el('span', '', null).textContent).toBe('');
  });
});

describe('home-data — years, aircraftCount', () => {
  test('période, année seule, conflit en cours', () => {
    const { years } = load();
    expect(years({ start_year: 1950, end_year: 1953 })).toBe('1950–1953');
    expect(years({ start_year: 1967, end_year: 1967 })).toBe('1967');
    expect(years({ start_year: 2022, end_year: null })).toBe('home.lp.since{"year":2022}');
  });

  test('singulier et pluriel, nombre formaté', () => {
    const { aircraftCount } = load();
    expect(aircraftCount(1)).toBe('home.lp.aircraft_count_one{"n":"1"}');
    expect(aircraftCount(1200)).toBe('home.lp.aircraft_count{"n":"1' + NBSP + '200"}');
  });
});

describe('home-data — load', () => {
  test('lance /api/home et /api/stats ensemble et renvoie les deux corps', async () => {
    const bodies = { '/api/home': { compare: [] }, '/api/stats': { airplanes: 830 } };
    global.auth = { fetchWithTimeout: jest.fn((url) => Promise.resolve({ ok: true, json: () => Promise.resolve(bodies[url]) })) };
    const result = await load().load();
    expect(global.auth.fetchWithTimeout).toHaveBeenCalledTimes(2);
    expect(result).toEqual({ home: bodies['/api/home'], stats: bodies['/api/stats'] });
  });

  test('une réponse en erreur rejette avec l\'URL et le statut', async () => {
    global.auth = {
      fetchWithTimeout: jest.fn((url) => Promise.resolve(url === '/api/home'
        ? { ok: false, status: 500 }
        : { ok: true, json: () => Promise.resolve({}) })),
    };
    await expect(load().load()).rejects.toThrow('/api/home : 500');
  });

  test('un échec réseau rejette', async () => {
    global.auth = { fetchWithTimeout: jest.fn(() => Promise.reject(new Error('timeout'))) };
    await expect(load().load()).rejects.toThrow('timeout');
  });
});

describe('home-data — whenI18nReady', () => {
  test('résolu aussitôt sans i18n ou si déjà chargé', async () => {
    const { whenI18nReady } = load();
    await expect(whenI18nReady()).resolves.toBeUndefined();
    delete window.i18n;
    await expect(whenI18nReady()).resolves.toBeUndefined();
  });

  test('attend isLoaded en sondant toutes les 30 ms', async () => {
    jest.useFakeTimers();
    window.i18n.isLoaded = false;
    const { whenI18nReady } = load();
    let done = false;
    whenI18nReady().then(() => { done = true; });
    await jest.advanceTimersByTimeAsync(90);
    expect(done).toBe(false);
    window.i18n.isLoaded = true;
    await jest.advanceTimersByTimeAsync(30);
    expect(done).toBe(true);
  });

  test('abandonne au délai donné (3 s par défaut)', async () => {
    jest.useFakeTimers();
    window.i18n.isLoaded = false;
    const { whenI18nReady } = load();
    const flags = { short: false, long: false };
    whenI18nReady(100).then(() => { flags.short = true; });
    whenI18nReady().then(() => { flags.long = true; });
    await jest.advanceTimersByTimeAsync(150);
    expect(flags).toEqual({ short: true, long: false });
    await jest.advanceTimersByTimeAsync(3000);
    expect(flags.long).toBe(true);
  });
});
