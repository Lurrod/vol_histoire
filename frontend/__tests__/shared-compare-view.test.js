/**
 * Comparateur : valeurs calculées (shared/aircraft-figures.js), profil de
 * capacités (shared/capability-profile.js) et rendu (shared/compare-view.js).
 */
let figures;
let profile;
let view;

beforeEach(() => {
  jest.resetModules();
  document.body.innerHTML = '';
  global.i18n = { t: (k) => k, currentLang: 'fr' };
  window.i18n = global.i18n;
  window.VH = { shared: { picture: { pictureHtml: (src) => window.VH.html`<img src="${src}" alt="">` } } };
  require('../js/shared/html');
  require('../js/shared/calendar-date');
  figures = require('../js/shared/aircraft-figures');
  profile = require('../js/shared/capability-profile');
  view = require('../js/shared/compare-view');
});

const mount = (items) => { document.body.innerHTML = view.groupsHtml(items).map(String).join(''); };
const row = (label) => [...document.querySelectorAll('.cmp-row')].find((r) => r.querySelector('.cmp-row-label').textContent === label);
const cells = (label) => [...row(label).querySelectorAll('.cmp-cell')].map((c) => c.textContent.replace(/^.*? : /, ''));
const item = (id, extra) => ({ id, slot: id, name: `A${id}`, armament: [], tech: [], missions: [], profileReady: true, ...extra });

describe('valeurs calculées', () => {
  test('poussée totale : moteurs multipliés, post-combustion préférée', () => {
    expect(figures.totalThrust({ thrust_dry: 50, thrust_wet: 75, engine_count: 2 })).toBe(150);
    expect(figures.totalThrust({ thrust_dry: '75.6', engine_count: '8' })).toBeCloseTo(604.8);
  });

  test('motorisation mixte ou donnée absente : aucune valeur inventée', () => {
    expect(figures.totalThrust({ engine_name: 'Atar 9C + 8 RB162', thrust_dry: 40, engine_count: 9 })).toBeNull();
    expect(figures.totalThrust({ engine_count: 2 })).toBeNull();
    expect(figures.thrustToWeight({ mtow: 1000 })).toBeNull();
    expect(figures.payload({ mtow: 900, empty_weight: 1000 })).toBeNull();
    expect(figures.wingLoading({ mtow: 1000 })).toBeNull();
    expect(figures.positive('')).toBeNull();
    expect(figures.positive('abc')).toBeNull();
  });
});

describe('profil de capacités', () => {
  test('notes plafonnées à 100, listes absentes comptées à zéro', () => {
    expect(profile.scores({ max_speed: 7058, max_range: 7500 }, { armament: Array(10) })).toEqual([100, 50, 50, 0, 0]);
  });

  test('valeur inconnue : pas de note, un tiret, jamais « 0 % »', () => {
    const values = profile.scores({ max_speed: 3529, max_range: null }, { armament: [], missions: [], tech: [] });
    expect(values).toEqual([100, null, 0, 0, 0]);
    expect(profile.percent(values[1])).toBe('—');
    expect(profile.polygonPoints(values)).not.toContain('NaN');
  });

  test('pourcentage : espace insécable en français, collé en anglais', () => {
    expect(profile.percent(65.6)).toBe('66\u00a0%');
    window.i18n.currentLang = 'en';
    expect(profile.percent(65.6)).toBe('66%');
  });
});

describe('comparateur complet', () => {
  const two = () => [
    item(1, { mach_max: 2.2, service_ceiling: 17000, thrust_wet: 95, engine_count: 1, length: 14.36, units_built: 601, production_start: 1978, production_end: 2007, max_speed: 2338 }),
    item(2, { mach_max: 1.8, service_ceiling: 15235, thrust_wet: 75, engine_count: 2, length: 15.27, units_built: 1300, production_start: 1986, max_speed: 1912 }),
  ];

  test('Mach, plafond, poussée, dimensions et production ; la meilleure est annoncée', () => {
    mount(two());
    expect(cells('Mach max')[0]).toMatch(/^2,2.*meilleure valeur/);
    expect(cells('Plafond')[1]).toBe('15\u00a0235 m');
    expect(cells('Poussée totale')).toEqual(['95 kN', expect.stringMatching(/^150 kN.*meilleure/)]);
    expect(cells('Années')).toEqual(['1978 – 2007', '1986 – aujourd’hui']);
  });

  test('dimensions et exemplaires : aucune valeur n’est « la meilleure »', () => {
    mount(two());
    ['Longueur', 'Exemplaires'].forEach((label) => {
      expect(row(label).querySelector('.cmp-best')).toBeNull();
      expect(row(label).querySelectorAll('.cmp-bar-fill')).toHaveLength(2);
    });
  });

  test('profils superposés : un trait et une légende par appareil, notes en texte', () => {
    mount(two());
    expect([...document.querySelectorAll('.cmp-shape')].map((p) => p.getAttribute('class').match(/cmp-line-\d/)[0])).toEqual(['cmp-line-1', 'cmp-line-2']);
    expect(document.querySelectorAll('.cmp-profile-legend li')).toHaveLength(2);
    expect(cells('Vitesse')).toEqual(['66\u00a0%', '54\u00a0%']);
  });

  test('listes non chargées : tiret pour cet appareil, pas de profil faux', () => {
    const items = two();
    mount([items[0], { ...items[1], profileReady: false }]);
    expect(document.querySelectorAll('.cmp-shape')).toHaveLength(1);
    expect(cells('Vitesse')[1]).toBe('—');
    mount(items.map((a) => ({ ...a, profileReady: false })));
    expect(document.querySelector('.cmp-profile')).toBeNull();
  });

  test('une seule année de production ; début inconnu : tiret', () => {
    mount([item(1, { production_start: 1950, production_end: 1950 }), item(2, {})]);
    expect(cells('Années')).toEqual(['1950', '—']);
  });

  test('en-tête échappé, photo absente remplacée', () => {
    document.body.innerHTML = String(view.headHtml({ id: 1, name: '<img onerror=x>', generation: 4 }));
    expect(document.querySelector('h3').textContent).toBe('<img onerror=x>');
    expect(document.querySelector('.cmp-img-placeholder')).not.toBeNull();
  });
});
