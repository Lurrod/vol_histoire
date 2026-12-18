/**
 * Tests unitaires — frontend/js/nations-map.js
 *
 * On teste l'échelle de teintes : c'est elle qui décide de la lisibilité de la
 * carte. Le rendu SVG lui-même dépend d'un fetch et de getScreenCTM, absents de
 * jsdom, et est couvert côté navigateur.
 */

global.escapeHtml = (s) => String(s);
global.i18n = { t: (key) => key };
global.auth = { fetchWithTimeout: jest.fn() };

const map = require('../js/nations-map');

describe('nations-map — paliers de teinte', () => {
  test('une nation sans fiche n\'est pas colorée', () => {
    expect(map.tierOf(0)).toBe(0);
    expect(map.tierOf(null)).toBe(0);
    expect(map.tierOf('abc')).toBe(0);
  });

  test('bornes des cinq paliers : 1–2, 3–9, 10–29, 30–99, 100+', () => {
    expect([1, 2, 3, 9, 10, 29, 30, 99, 100, 268].map(n => map.tierOf(n)))
      .toEqual([1, 1, 2, 2, 3, 3, 4, 4, 5, 5]);
    // Les comptes peuvent arriver de l'API en chaîne (COUNT de PostgreSQL)
    expect(map.tierOf('40')).toBe(4);
  });

  test('les paliers ne décroissent jamais quand le nombre de fiches monte', () => {
    let previous = 0;
    for (let n = 1; n <= 300; n++) {
      const tier = map.tierOf(n);
      expect(tier).toBeGreaterThanOrEqual(previous);
      expect(tier).toBeLessThanOrEqual(map.TIER_FLOORS.length);
      previous = tier;
    }
  });

  test('les nations moyennes ne se confondent plus avec les petites', () => {
    // Sous l'ancienne échelle racine (max 268), 1, 9 et 16 fiches partageaient
    // le palier 1 : vingt-cinq nations sur trente-quatre de la même teinte.
    const tiers = new Set([1, 9, 16].map(n => map.tierOf(n)));
    expect(tiers.size).toBe(3);
  });

  test('tranche écrite de chaque palier', () => {
    expect(map.TIER_FLOORS.map((_, i) => map.tierRange(i)))
      .toEqual(['1–2', '3–9', '10–29', '30–99', '100+']);
  });
});

describe('nations-map — montage accessible (A11Y-010)', () => {
  const SVG = '<svg xmlns="http://www.w3.org/2000/svg" class="world-map" role="img" aria-hidden="true">'
    + '<g class="wm-nations"><path class="wm-nation" data-code="FRA" d="M0 0"/>'
    + '<path class="wm-nation" data-code="LBY" d="M1 1"/></g></svg>';

  beforeEach(() => {
    jest.resetModules();
    global.auth = {
      fetchWithTimeout: jest.fn(() => Promise.resolve({
        ok: true,
        json: () => Promise.resolve([{ code: 'FRA', name: 'France', name_fr: 'France', count: 40 }]),
      })),
    };
    global.fetch = jest.fn(() => Promise.resolve({ ok: true, text: () => Promise.resolve(SVG) }));
    document.body.innerHTML = '<section id="m"><div class="nations-map-canvas"></div>'
      + '<div class="nations-map-tooltip"></div></section>';
  });

  afterEach(() => { delete global.fetch; });

  test('le SVG monté est un groupe nommé, plus une image aux pays masqués', async () => {
    const fresh = require('../js/nations-map');
    await fresh.mount(document.getElementById('m'));
    const svg = document.querySelector('#m svg');
    expect(svg.getAttribute('role')).toBe('group');
    expect(svg.hasAttribute('aria-hidden')).toBe(false);
    expect(svg.getAttribute('aria-label')).toBe('home.nations_map_aria');
    const france = svg.querySelector('[data-code="FRA"]');
    expect(france.getAttribute('tabindex')).toBe('0');
    expect(france.getAttribute('role')).toBe('link');
    // Pays sans fiche : décor, non focalisable
    expect(svg.querySelector('[data-code="LBY"]').hasAttribute('tabindex')).toBe(false);
  });
});
