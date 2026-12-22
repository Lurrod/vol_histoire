/**
 * Fiche appareil : altitude maximale à l'échelle
 * (js/details/altitude-scale.js), « Fiche suivante » (js/details/next-sheet.js).
 */
const fr = require('../locales/fr.json').details;

let altitude;
let next;
const num = (v, digits = 2) => Number(v).toFixed(digits).replace(/\.?0+$/, '') || '0';

beforeEach(() => {
  jest.resetModules();
  document.body.innerHTML = '<figure id="altitude-scale" hidden></figure><section id="next-sheet" hidden></section>';
  global.i18n = {
    currentLang: 'fr',
    t: (k, p = {}) => Object.keys(p).reduce((s, n) => s.split(`{${n}}`).join(p[n]), fr[k.replace('details.', '')] || k),
  };
  window.VH = {
    details: { data: { formatNumber: num, slugify: (s) => s.toLowerCase().replace(/\s+/g, '-') } },
    shared: { picture: { pictureHtml: (src, o) => window.VH.html`<img src="${src}" sizes="${o.sizes}" alt="">` } },
  };
  require('../js/shared/html');
  altitude = require('../js/details/altitude-scale');
  next = require('../js/details/next-sheet');
});

describe('échelle d’altitude', () => {
  const figure = () => document.getElementById('altitude-scale');

  test('plafond, Everest et avion de ligne à la même échelle', () => {
    altitude.render({ name: 'X <b>', service_ceiling: 20000 });
    expect(figure().hidden).toBe(false);
    const level = (sel) => Number(figure().querySelector(sel).style.getPropertyValue('--alt'));
    const [e, a, s] = ['everest', 'airliner', 'self'].map((k) => level(`.alt-mark-${k}`));
    expect(e / s).toBeCloseTo(altitude.EVEREST / 20000, 3);
    expect(a / s).toBeCloseTo(altitude.AIRLINER / 20000, 3);
    expect(s).toBeLessThan(1);
    expect(figure().querySelector('b')).toBeNull();
    expect(figure().querySelectorAll('.alt-mark')).toHaveLength(3);
    expect(level('.alt-tick:nth-child(3)') / s).toBeCloseTo(10000 / 20000, 3);
    expect(figure().innerHTML).not.toMatch(/<[^>]+ style="(?!--alt)/);
  });

  test.each([[12000, 3], [22000, 5], [27000, 3], [112000, 3]])('haut à %s m : %s graduations rondes, sol compris', (top, count) => {
    const list = altitude.ticks(top);
    expect(list).toHaveLength(count);
    expect(list[0]).toBe(0);
    expect(list[list.length - 1]).toBeLessThanOrEqual(top);
  });

  test.each([[5000, 'below_both'], [9000, 'between'], [11000, 'at_airliner'], [18000, 'above_both']])('%s m : phrase %s, sans variable oubliée', (ceiling, key) => {
    const seen = [];
    const t = global.i18n.t;
    global.i18n.t = (k, p) => { seen.push(k); return t(k, p); };
    const text = altitude.altitudeSentence(ceiling, num);
    expect(seen).toEqual([`details.altitude_${key}`]);
    expect(text).not.toMatch(/[{}]|details\./);
    expect(text).toContain('Everest');
  });

  test('plafond inconnu : figure masquée et vidée ; page sans figure : aucune erreur', () => {
    altitude.render({ name: 'X', service_ceiling: 9000 });
    altitude.render({ name: 'X', service_ceiling: null });
    expect(figure().hidden).toBe(true);
    expect(figure().innerHTML).toBe('');
    document.body.innerHTML = '';
    expect(() => altitude.render({ service_ceiling: 1 })).not.toThrow();
  });
});

describe('fiche suivante', () => {
  const section = () => document.getElementById('next-sheet');

  test('lien vers le successeur, repéré pour l’agrandissement de sa photo', () => {
    next.render({ successor_id: 12, successor_name: 'Rafale M', successor_image: '/assets/airplanes/r.jpg' });
    const link = section().querySelector('a');
    expect(section().hidden).toBe(false);
    expect(link.getAttribute('href')).toBe('/details/rafale-m-12');
    expect(link.dataset).toMatchObject({ morphId: '12', morphFrom: 'next' });
    expect(link.querySelector('[data-morph="photo"] img').getAttribute('src')).toBe('/assets/airplanes/r.jpg');
  });

  test('sans photo : image de remplacement dans la langue du site', () => {
    global.i18n.currentLang = 'en';
    next.render({ successor_id: 12, successor_name: 'X' });
    expect(section().querySelector('img').getAttribute('src')).toBe('/assets/logo/placeholder-airplane-en.svg');
  });

  test('sans successeur : section masquée ; page sans section : aucune erreur', () => {
    next.render({ successor_id: 12, successor_name: 'X' });
    next.render({ successor_id: null });
    expect(section().hidden).toBe(true);
    expect(section().children).toHaveLength(0);
    document.body.innerHTML = '';
    expect(() => next.render({ successor_id: 1, successor_name: 'X' })).not.toThrow();
  });
});
