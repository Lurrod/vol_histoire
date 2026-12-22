/**
 * Tests — frontend/js/timeline/{frise,minimap,keyboard,lens}.js et timeline.js
 * Piste horizontale (repère de lecture, sauts, molette, glisser), mini-carte
 * (traits, fenêtre, odomètre, décennies, liens directs), clavier, filtres
 * « par nation » / « par type » et démarrage de la page. jsdom n'a pas de mise
 * en page : les rectangles, tailles de défilement, rAF et matchMedia sont simulés.
 */
global.escapeHtml = (s) => String(s == null ? '' : s).replace(/[&<>"']/g, c => ({
  '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;',
}[c]));
const fakeT = (key) => key;
const I18N = { currentLang: 'fr', t: fakeT, isLoaded: true };
window.i18n = I18N;
window.VH = {
  shared: {
    buildDetailsPath: (id, name) => `/details/${String(name).toLowerCase().replace(/[^a-z0-9]+/g, '-')}-${id}`,
    picture: {
      pictureHtml: (src, o) => window.VH.html`<picture data-src="${src}"><img alt="${o.alt}"></picture>`,
      thumbHtml: (src) => window.VH.html`<picture class="thumb" data-src="${src}"></picture>`,
    },
  },
};

require('./helpers/motion-env').loadMotion();
require('../js/timeline/util');
const era = require('../js/timeline/era');
require('../js/timeline/data');
require('../js/timeline/render');
require('../js/timeline/conflicts');
require('../js/timeline/sheet');
const frise = require('../js/timeline/frise');
const minimap = require('../js/timeline/minimap');
const keyboard = require('../js/timeline/keyboard');
const lens = require('../js/timeline/lens');

const ROLLING = window.VH.rollingNumber;
const realAdd = window.EventTarget.prototype.addEventListener;

/* ---------------------------------------------------------------------- */
/* Simulation de la mise en page                                           */
/* ---------------------------------------------------------------------- */

let rects;       // rectangles explicites (élément → rect), prioritaires
let horizontal;  // overflow-x calculé de la piste
let reduced;     // prefers-reduced-motion
let pending;     // images d'animation en attente (id → rappel)
let frameSeq;
const windowListeners = [];

const box = (left, right, extra = {}) => ({
  left, right, width: right - left, top: 0, bottom: 0, height: 0, ...extra,
});

/* Disposition par défaut : volet de récit de 200 px puis une colonne de 100 px
 * par année ; deux décennies de deux années → [0,400) et [400,800). */
function defaultRect(el) {
  const years = [...document.querySelectorAll('.tl-year')];
  const chapters = [...document.querySelectorAll('.tl-chapter')];
  if (el.classList.contains('tl-year')) {
    const ci = chapters.indexOf(el.closest('.tl-chapter'));
    const left = 200 + years.indexOf(el) * 100 + ci * 200;
    return box(left, left + 100);
  }
  if (el.classList.contains('tl-chapter')) {
    const own = el.querySelectorAll('.tl-year');
    if (own.length === 0) return box(0, 0);
    const first = defaultRect(own[0]);
    const last = defaultRect(own[own.length - 1]);
    return box(first.left - 200, last.right);
  }
  return box(0, 0);
}

function flushFrames(max = 300) {
  for (let i = 0; i < max && pending.size > 0; i++) {
    const batch = [...pending.values()];
    pending.clear();
    batch.forEach(cb => cb());
  }
}

beforeEach(() => {
  document.body.innerHTML = '';
  rects = new Map();
  horizontal = true;
  reduced = false;
  pending = new Map();
  frameSeq = 0;
  frise._reset();
  minimap._reset();
  window.VH.rollingNumber = ROLLING;
  window.i18n = I18N;
  I18N.currentLang = 'fr';
  I18N.t = fakeT;
  I18N.isLoaded = true;
  window.history.replaceState(null, '', '/timeline');
  window.scrollTo = jest.fn();
  window.innerHeight = 1000;
  window.matchMedia = jest.fn(() => ({ matches: reduced }));
  global.requestAnimationFrame = window.requestAnimationFrame = jest.fn(cb => {
    frameSeq += 1;
    pending.set(frameSeq, cb);
    return frameSeq;
  });
  global.cancelAnimationFrame = window.cancelAnimationFrame = jest.fn(id => { pending.delete(id); });
  jest.spyOn(window.Element.prototype, 'getBoundingClientRect')
    .mockImplementation(function rect() { return rects.get(this) || defaultRect(this); });
  jest.spyOn(window, 'getComputedStyle').mockImplementation(() => ({
    overflowX: horizontal ? 'auto' : 'visible', display: 'block',
  }));
  jest.spyOn(window, 'addEventListener').mockImplementation((type, fn, opts) => {
    windowListeners.push([type, fn]);
    realAdd.call(window, type, fn, opts);
  });
});

afterEach(() => {
  jest.useRealTimers();
  jest.restoreAllMocks();
  windowListeners.splice(0).forEach(([type, fn]) => window.removeEventListener(type, fn));
  delete window.ResizeObserver;
  delete global.ResizeObserver;
});

const $ = (sel) => document.querySelector(sel);
const $$ = (sel) => [...document.querySelectorAll(sel)];

/** Piste factice : deux décennies, quatre années, piste de 800 px dans 400. */
function buildTrack() {
  document.body.innerHTML = `
    <header class="site-header"></header>
    <section id="tl-scroller"><div id="tl-chapters">
      <section class="tl-chapter" id="ch-1940" data-decade="1940"><ol class="tl-years">
        <li class="tl-year" id="y-1945" data-year="1945" data-count="3"></li>
        <li class="tl-year" id="y-1946" data-year="1946" data-count="0"></li>
      </ol></section>
      <section class="tl-chapter" id="ch-1950" data-decade="1950"><ol class="tl-years">
        <li class="tl-year" id="y-1950" data-year="1950" data-count="6"></li>
        <li class="tl-year" id="y-1951" data-year="1951" data-count="1"></li>
      </ol></section>
    </div></section>`;
  const s = $('#tl-scroller');
  const def = (el, name, value) => Object.defineProperty(el, name, { value, writable: true, configurable: true });
  def(s, 'scrollWidth', 800);
  def(s, 'clientWidth', 400);
  def(s, 'scrollLeft', 0);
  def($('#tl-chapters'), 'scrollWidth', 800);
  s.scrollTo = jest.fn(({ left }) => { s.scrollLeft = left; });
  return s;
}

function ptr(type, target, { x = 0, id = 1, pointerType = 'mouse', button = 0 } = {}) {
  const e = new window.MouseEvent(type, { bubbles: true, cancelable: true, clientX: x, button });
  Object.defineProperty(e, 'pointerType', { value: pointerType });
  Object.defineProperty(e, 'pointerId', { value: id });
  target.dispatchEvent(e);
  return e;
}

const wheelEvent = (props) => ({
  ctrlKey: false, shiftKey: false, deltaX: 0, deltaY: 0, deltaMode: 0, preventDefault: jest.fn(), ...props,
});

/* ====================================================================== */
/* frise — mesure et repérage                                             */
/* ====================================================================== */

describe('frise — mesure et repérage', () => {
  test('isHorizontal : défilement horizontal réel seulement', () => {
    expect(frise.isHorizontal()).toBe(false); // pas de piste
    const s = buildTrack();
    expect(frise.isHorizontal()).toBe(true);
    horizontal = false;
    expect(frise.isHorizontal()).toBe(false);
    horizontal = true;
    s.clientWidth = 800; // rien à faire défiler
    expect(frise.isHorizontal()).toBe(false);
    s.clientWidth = 400;
    const real = window.getComputedStyle;
    window.getComputedStyle = undefined;
    try { expect(frise.isHorizontal()).toBe(false); } finally { window.getComputedStyle = real; }
  });

  test('measure : positions relatives à la piste, largeur totale', () => {
    buildTrack();
    rects.set($('#tl-chapters'), box(100, 900)); // décalée de 100 px dans la page
    $$('.tl-chapter, .tl-year').forEach(el => {
      const r = defaultRect(el);
      rects.set(el, box(r.left + 100, r.right + 100));
    });
    const out = frise.measure();
    expect(out.total).toBe(800);
    expect(out.chapters).toEqual([
      { decade: 1940, left: 0, right: 400 }, { decade: 1950, left: 400, right: 800 },
    ]);
    expect(out.years.map(y => [y.year, y.decade, y.left, y.right])).toEqual([
      [1945, 1940, 200, 300], [1946, 1940, 300, 400], [1950, 1950, 600, 700], [1951, 1950, 700, 800],
    ]);
  });

  test('measure : sans largeur de défilement, la fin de la dernière décennie ; sans piste, rien', () => {
    expect(frise.measure()).toEqual({ years: [], chapters: [], total: 0 });
    buildTrack();
    $('#tl-chapters').scrollWidth = 0;
    expect(frise.measure().total).toBe(800);
    $('#tl-chapters').innerHTML = '';
    expect(frise.measure().total).toBe(0);
  });

  test('locate : année sous le point, repli sur les bouts et sur une décennie sans année', () => {
    buildTrack();
    const { years, chapters } = frise.measure();
    expect(frise.locate(0, [], [])).toBeNull();
    expect(frise.locate(250)).toEqual({ year: 1945, decade: 1940 });
    expect(frise.locate(350)).toEqual({ year: 1946, decade: 1940 });
    expect(frise.locate(100)).toEqual({ year: 1945, decade: 1940 }); // dans le volet de récit
    expect(frise.locate(-50)).toEqual({ year: 1945, decade: 1940 });
    expect(frise.locate(5000)).toEqual({ year: 1951, decade: 1950 });
    expect(frise.locate(650, years, chapters)).toEqual({ year: 1950, decade: 1950 });
    const bare = [{ decade: 1960, left: 0, right: 100 }];
    expect(frise.locate(50, years, bare)).toEqual({ year: 1945, decade: 1940 });
  });

  test('locateVertical : colonne qui croise 35 % de la hauteur, années masquées ignorées', () => {
    buildTrack();
    const [a, b, c, d] = $$('.tl-year');
    const at = (el, top, height) => rects.set(el, box(0, 0, { top, height }));
    expect(frise.locateVertical()).toBeNull(); // aucune boîte
    at(a, 0, 0); at(b, 300, 100); at(c, 600, 100); at(d, 0, 0);
    expect(frise.locateVertical()).toEqual({ year: 1946, decade: 1940 });
    at(b, 400, 100); // tout est sous le repère (350) : la première année visible
    expect(frise.locateVertical()).toEqual({ year: 1946, decade: 1940 });
    at(a, 100, 100);
    expect(frise.locateVertical()).toEqual({ year: 1945, decade: 1940 });
  });

  test('update : horizontale → repère à 40 %, fenêtre en parts de la piste', () => {
    const s = buildTrack();
    const onChange = jest.fn();
    frise.update(); // sans rien
    frise.init(onChange);
    frise.update(); // avant mesure : total nul
    expect(onChange).toHaveBeenLastCalledWith({ here: null, start: 0, size: 1 });
    frise.measure();
    s.scrollLeft = 100; // repère à 100 + 160 = 260
    frise.update();
    expect(onChange).toHaveBeenLastCalledWith({
      here: { year: 1945, decade: 1940 }, start: 100 / 800, size: 400 / 800,
    });
    s.scrollLeft = 400; // repère à 560 → décennie 1950, avant sa première année
    frise.update();
    expect(onChange.mock.calls.at(-1)[0].here).toEqual({ year: 1950, decade: 1950 });
  });

  test('update : verticale → année sous 35 % de la hauteur, fenêtre pleine', () => {
    buildTrack();
    horizontal = false;
    rects.set($('#y-1950'), box(0, 0, { top: 100, height: 50 }));
    const onChange = jest.fn();
    frise.init(onChange);
    frise.update();
    expect(onChange).toHaveBeenLastCalledWith({ here: { year: 1950, decade: 1950 }, start: 0, size: 1 });
  });
});

/* ====================================================================== */
/* frise — sauts                                                          */
/* ====================================================================== */

describe('frise — sauts', () => {
  test('scrollToX : borné à la piste, arrondi, doux ou immédiat', () => {
    const s = buildTrack();
    frise.scrollToX(120.6);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 121, behavior: 'smooth' });
    frise.scrollToX(-50, false);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 0, behavior: 'auto' });
    frise.scrollToX(Number.MAX_SAFE_INTEGER);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 400, behavior: 'smooth' });
    reduced = true;
    frise.scrollToX(10);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 10, behavior: 'auto' });
  });

  test('scrollToX : sans scrollTo, position posée directement ; sans piste, rien', () => {
    frise.scrollToX(10);
    const s = buildTrack();
    delete s.scrollTo;
    frise.scrollToX(77);
    expect(s.scrollLeft).toBe(77);
  });

  test('scrollToX : interrompt le glissé de la molette', () => {
    buildTrack();
    frise.onWheel(wheelEvent({ deltaY: 100 }));
    expect(pending.size).toBe(1);
    frise.scrollToX(0);
    expect(pending.size).toBe(0);
  });

  test('goToDecade : décennie amenée à gauche avec une marge ; absente → faux', () => {
    const s = buildTrack();
    expect(frise.goToDecade(1999)).toBe(false);
    expect(frise.goToDecade(1950, false)).toBe(true);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 376, behavior: 'auto' });
    expect(frise.goToDecade(1940)).toBe(true);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 0, behavior: 'smooth' }); // -24 borné à 0
    // Un élément du même identifiant hors de la piste n'a pas de position.
    document.body.insertAdjacentHTML('beforeend', '<div id="ch-1960"></div>');
    s.scrollTo.mockClear();
    expect(frise.goToDecade(1960)).toBe(true);
    expect(s.scrollTo).not.toHaveBeenCalled();
  });

  test('goToDecade : frise verticale → défilement de la page', () => {
    const s = buildTrack();
    horizontal = false;
    expect(frise.goToDecade(1950)).toBe(true);
    expect(window.scrollTo).toHaveBeenCalledWith({ top: expect.any(Number), behavior: 'smooth' });
    expect(s.scrollTo).not.toHaveBeenCalled();
  });

  test('goToYear : année placée sous le repère de lecture ; absente → faux', () => {
    const s = buildTrack();
    expect(frise.goToYear(1999)).toBe(false);
    expect(frise.goToYear(1946, false)).toBe(true);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 164, behavior: 'auto' }); // 300 - 160 + 24
    expect(frise.goToYear(1951)).toBe(true);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 400, behavior: 'smooth' }); // borné
    document.body.insertAdjacentHTML('beforeend', '<div id="y-1999"></div>');
    s.scrollTo.mockClear();
    expect(frise.goToYear(1999)).toBe(true);
    expect(s.scrollTo).not.toHaveBeenCalled();
  });

  test('goToYear : frise verticale → défilement de la page', () => {
    buildTrack();
    horizontal = false;
    expect(frise.goToYear(1950)).toBe(true);
    expect(window.scrollTo).toHaveBeenCalled();
  });

  test('goToFraction : part de la piste amenée au centre ; rien avant la mesure', () => {
    const s = buildTrack();
    frise.goToFraction(0.5);
    expect(s.scrollTo).not.toHaveBeenCalled();
    frise.measure();
    frise.goToFraction(0.5, false);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 200, behavior: 'auto' });
    $('#tl-scroller').remove();
    expect(() => frise.goToFraction(0.1)).not.toThrow();
  });

  test('step : année voisine, décennie voisine, faux aux deux bouts', () => {
    const s = buildTrack();
    frise.measure();
    expect(frise.step(1, 'year')).toBe(true);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 164, behavior: 'smooth' }); // 1946
    s.scrollLeft = 0;
    expect(frise.step(-1, 'year')).toBe(false);
    expect(frise.step(1, 'decade')).toBe(true);
    expect(s.scrollTo).toHaveBeenLastCalledWith({ left: 376, behavior: 'smooth' });
    s.scrollLeft = 0;
    expect(frise.step(-1, 'decade')).toBe(false);
    s.scrollLeft = 400; // repère à 560 : 1950
    expect(frise.step(1, 'decade')).toBe(false);
    expect(frise.step(-1, 'decade')).toBe(true);
  });

  test('step : verticale, décennies lues dans le DOM avant toute mesure ; rien de visible → faux', () => {
    buildTrack();
    horizontal = false;
    expect(frise.step(1, 'decade')).toBe(false); // aucune année avec une boîte
    rects.set($('#y-1945'), box(0, 0, { top: 0, height: 50 }));
    expect(frise.step(1, 'decade')).toBe(true);
    expect(window.scrollTo).toHaveBeenCalled();
    frise.measure();
    expect(frise.step(1, 'year')).toBe(true);
  });

  test('atEdge : bouts de la piste ; toujours vrai sans piste ou en vertical', () => {
    expect(frise.atEdge(1)).toBe(true);
    const s = buildTrack();
    expect(frise.atEdge(-1)).toBe(true);
    expect(frise.atEdge(1)).toBe(false);
    s.scrollLeft = 399.5;
    expect(frise.atEdge(1)).toBe(true);
    expect(frise.atEdge(-1)).toBe(false);
    horizontal = false;
    expect(frise.atEdge(1)).toBe(true);
  });
});

/* ====================================================================== */
/* frise — molette                                                        */
/* ====================================================================== */

describe('frise — molette', () => {
  test('gestes laissés au navigateur : Ctrl, Maj, geste horizontal, delta nul, frise verticale', () => {
    buildTrack();
    const ignored = [
      wheelEvent({ deltaY: 50, ctrlKey: true }),
      wheelEvent({ deltaY: 50, shiftKey: true }),
      wheelEvent({ deltaY: 50, deltaX: 80 }),
      wheelEvent({ deltaY: 0 }),
    ];
    ignored.forEach(e => { frise.onWheel(e); expect(e.preventDefault).not.toHaveBeenCalled(); });
    horizontal = false;
    const v = wheelEvent({ deltaY: 50 });
    frise.onWheel(v);
    expect(v.preventDefault).not.toHaveBeenCalled();
    expect(pending.size).toBe(0);
  });

  test('glissé amorti : la piste rejoint la cible image après image', () => {
    const s = buildTrack();
    const e = wheelEvent({ deltaY: 100 });
    frise.onWheel(e);
    expect(e.preventDefault).toHaveBeenCalled();
    expect(s.scrollLeft).toBe(0);
    frise.onWheel(wheelEvent({ deltaY: 50 })); // cumul sur la cible, sans second rappel
    expect(pending.size).toBe(1);
    [...pending.values()][0]();
    expect(s.scrollLeft).toBeCloseTo(33, 0); // 22 % de 150
    flushFrames();
    expect(s.scrollLeft).toBe(150);
    expect(pending.size).toBe(0);
  });

  test('deltaMode : lignes (32 px) et pages (largeur visible)', () => {
    const s = buildTrack();
    frise.onWheel(wheelEvent({ deltaY: 2, deltaMode: 1 }));
    flushFrames();
    expect(s.scrollLeft).toBe(64);
    s.scrollLeft = 0;
    frise.onWheel(wheelEvent({ deltaY: 1, deltaMode: 2 }));
    flushFrames();
    expect(s.scrollLeft).toBe(400);
  });

  test('bouts de la piste : la page reprend la main', () => {
    const s = buildTrack();
    const up = wheelEvent({ deltaY: -30 });
    frise.onWheel(up);
    expect(up.preventDefault).not.toHaveBeenCalled();
    s.scrollLeft = 400;
    const down = wheelEvent({ deltaY: 30 });
    frise.onWheel(down);
    expect(down.preventDefault).not.toHaveBeenCalled();
    // Cible déjà au bout : même chose, même si la piste n'y est pas encore.
    s.scrollLeft = 0;
    frise.onWheel(wheelEvent({ deltaY: 900 }));
    const more = wheelEvent({ deltaY: 5 });
    frise.onWheel(more);
    expect(more.preventDefault).not.toHaveBeenCalled();
  });

  test('cible bornée à la longueur de la piste', () => {
    const s = buildTrack();
    s.scrollLeft = 390;
    frise.onWheel(wheelEvent({ deltaY: 100 }));
    flushFrames();
    expect(s.scrollLeft).toBe(400);
  });

  test('petit écart : position posée sans animation', () => {
    const s = buildTrack();
    frise.onWheel(wheelEvent({ deltaY: 0.5 }));
    flushFrames();
    expect(s.scrollLeft).toBe(0.5);
  });

  test('mouvement réduit : déplacement immédiat, aucun rappel d\'image', () => {
    const s = buildTrack();
    reduced = true;
    frise.onWheel(wheelEvent({ deltaY: 120 }));
    expect(s.scrollLeft).toBe(120);
    expect(pending.size).toBe(0);
    frise.onWheel(wheelEvent({ deltaY: 30 })); // la cible repart de la position réelle
    expect(s.scrollLeft).toBe(150);
  });

  test('glissé interrompu ou piste disparue : le rappel s\'arrête sans erreur', () => {
    const s = buildTrack();
    frise.onWheel(wheelEvent({ deltaY: 100 }));
    const stale = [...pending.values()][0];
    frise.scrollToX(0); // annule : cible effacée
    expect(() => stale()).not.toThrow();
    expect(pending.size).toBe(0);
    frise.onWheel(wheelEvent({ deltaY: 100 }));
    s.remove();
    expect(() => flushFrames()).not.toThrow();
  });

  test('écouteur lié par init : la molette de la piste est interceptée', () => {
    const s = buildTrack();
    frise.init(jest.fn());
    const e = new window.WheelEvent('wheel', { deltaY: 80, bubbles: true, cancelable: true });
    s.dispatchEvent(e);
    expect(e.defaultPrevented).toBe(true);
  });
});

/* ====================================================================== */
/* frise — glisser à la souris et initialisation                          */
/* ====================================================================== */

describe('frise — glisser à la souris', () => {
  let s;
  let child;
  beforeEach(() => {
    s = buildTrack();
    s.insertAdjacentHTML('beforeend', '<a id="lien" href="#x">lien</a><input id="champ">');
    child = $('#lien');
    s.setPointerCapture = jest.fn();
    frise.init(jest.fn());
  });

  test('sous le seuil rien ne bouge ; au-delà, la piste suit le pointeur', () => {
    s.scrollLeft = 200;
    ptr('pointerdown', child, { x: 300 });
    ptr('pointermove', child, { x: 297 });
    expect(s.classList.contains('is-dragging')).toBe(false);
    expect(s.scrollLeft).toBe(200);
    window.getSelection = jest.fn(() => ({ removeAllRanges: jest.fn() }));
    ptr('pointermove', child, { x: 250 });
    expect(s.classList.contains('is-dragging')).toBe(true);
    expect(s.setPointerCapture).toHaveBeenCalledWith(1);
    expect(window.getSelection().removeAllRanges).toBeDefined();
    expect(s.scrollLeft).toBe(250);
    ptr('pointermove', child, { x: 290 });
    expect(s.scrollLeft).toBe(210);
    expect(s.setPointerCapture).toHaveBeenCalledTimes(1);
  });

  test('capture refusée ou sélection indisponible : le glisser continue', () => {
    s.setPointerCapture = jest.fn(() => { throw new Error('relâché'); });
    const realSel = window.getSelection;
    window.getSelection = undefined;
    try {
      ptr('pointerdown', child, { x: 100 });
      ptr('pointermove', child, { x: 50 });
      expect(s.classList.contains('is-dragging')).toBe(true);
      ptr('pointerup', child);
      window.getSelection = () => ({});
      ptr('pointerdown', child, { x: 100 });
      ptr('pointermove', child, { x: 50 });
      expect(s.classList.contains('is-dragging')).toBe(true);
    } finally { window.getSelection = realSel; }
  });

  test('appuis ignorés : doigt, bouton secondaire, champ de saisie, frise verticale', () => {
    ptr('pointerdown', child, { x: 100, pointerType: 'touch' });
    ptr('pointerdown', child, { x: 100, button: 2 });
    ptr('pointerdown', $('#champ'), { x: 100 });
    horizontal = false;
    ptr('pointerdown', child, { x: 100 });
    horizontal = true;
    ptr('pointermove', child, { x: 0 });
    expect(s.classList.contains('is-dragging')).toBe(false);
    expect(s.scrollLeft).toBe(0);
  });

  test('autre pointeur ou aucun appui : mouvements et relâchements ignorés', () => {
    ptr('pointermove', child, { x: 0 }); // sans appui
    ptr('pointerup', child);
    ptr('pointerdown', child, { x: 100, id: 1 });
    ptr('pointermove', child, { x: 0, id: 2 });
    expect(s.classList.contains('is-dragging')).toBe(false);
    ptr('pointermove', child, { x: 0, id: 1 });
    ptr('pointerup', child, { id: 2 });
    expect(s.classList.contains('is-dragging')).toBe(true);
  });

  test('le clic qui suit un glisser est avalé, puis l\'écouteur est retiré', () => {
    jest.useFakeTimers({ doNotFake: ['requestAnimationFrame', 'cancelAnimationFrame'] });
    const onClick = jest.fn();
    child.addEventListener('click', onClick);
    ptr('pointerdown', child, { x: 100 });
    ptr('pointermove', child, { x: 40 });
    ptr('pointerup', child);
    expect(s.classList.contains('is-dragging')).toBe(false);
    child.click();
    expect(onClick).not.toHaveBeenCalled();
    // Aucun clic n'a suivi : le délai retire l'écouteur.
    ptr('pointerdown', child, { x: 100 });
    ptr('pointermove', child, { x: 40 });
    ptr('pointercancel', child);
    jest.runOnlyPendingTimers();
    child.click();
    expect(onClick).toHaveBeenCalledTimes(1);
  });

  test('simple clic sans glisser : rien d\'avalé', () => {
    const onClick = jest.fn();
    child.addEventListener('click', onClick);
    ptr('pointerdown', child, { x: 100 });
    ptr('pointerup', child);
    child.click();
    expect(onClick).toHaveBeenCalledTimes(1);
  });

  test('un appui arrête le glissé de la molette ; dragstart natif empêché', () => {
    frise.onWheel(wheelEvent({ deltaY: 100 }));
    expect(pending.size).toBe(1);
    ptr('pointerdown', child, { x: 100 });
    expect(pending.size).toBe(0);
    const e = new window.Event('dragstart', { bubbles: true, cancelable: true });
    child.dispatchEvent(e);
    expect(e.defaultPrevented).toBe(true);
  });
});

describe('frise — init', () => {
  test('défilement : un seul rappel par image, état reporté à l\'écouteur', () => {
    const s = buildTrack();
    const onChange = jest.fn();
    frise.init(onChange);
    frise.measure();
    s.scrollLeft = 100;
    s.dispatchEvent(new window.Event('scroll'));
    window.dispatchEvent(new window.Event('scroll'));
    expect(pending.size).toBe(1);
    flushFrames();
    expect(onChange).toHaveBeenCalledTimes(1);
    window.dispatchEvent(new window.Event('scroll'));
    flushFrames();
    expect(onChange).toHaveBeenCalledTimes(2);
  });

  test('une seule liaison : un second init ne fait que changer d\'écouteur', () => {
    const s = buildTrack();
    const spy = jest.spyOn(s, 'addEventListener');
    const first = jest.fn();
    const second = jest.fn();
    frise.init(first);
    const bound = spy.mock.calls.length;
    frise.init(second);
    frise.init('pas une fonction');
    expect(spy.mock.calls.length).toBe(bound);
    frise.update();
    expect(second).toHaveBeenCalled();
    expect(first).not.toHaveBeenCalled();
  });

  test('sans piste : rien n\'est lié, l\'écouteur est tout de même gardé', () => {
    const onChange = jest.fn();
    frise.init(onChange);
    expect(pending.size).toBe(0);
    buildTrack();
    frise.update();
    expect(onChange).toHaveBeenCalled();
  });
});

/* ====================================================================== */
/* minimap                                                                */
/* ====================================================================== */

describe('minimap', () => {
  const DECADES = [{ decade: 1940 }, { decade: 1950 }, { decade: 1960 }];
  const LAYOUT = {
    years: [
      { year: 1945, left: 200, right: 300 }, { year: 1946, left: 300, right: 400 },
      { year: 1950, left: 600, right: 700 }, { year: 1999, left: 700, right: 800 },
    ],
    chapters: [{ decade: 1940, left: 0, right: 400 }, { decade: 1950, left: 400, right: 800 }],
    total: 800,
  };
  const prop = (el, name) => el.style.getPropertyValue(name);

  function page() {
    buildTrack();
    document.body.insertAdjacentHTML('beforeend', `
      <nav id="tl-ruler"><span id="tl-bar-year"></span><span id="tl-bar-era"></span><div id="tl-map"></div></nav>`);
  }

  beforeEach(() => {
    page();
    jest.spyOn(ROLLING, 'setText').mockImplementation((el, text) => { el.textContent = text; });
  });

  test('tickYear : 1945 pour la décennie 1940, la décennie sinon', () => {
    expect(minimap.tickYear(1940)).toBe(1945);
    expect(minimap.tickYear(1960)).toBe(1960);
  });

  test('render : structure, un bouton par décennie, libellé d\'accès', () => {
    minimap.render(DECADES);
    const buttons = $$('.tl-map-decade');
    expect(buttons.map(b => [b.dataset.decade, b.textContent])).toEqual([
      ['1940', '1945'], ['1950', '1950'], ['1960', '1960'],
    ]);
    expect(buttons[0].type).toBe('button');
    expect(buttons[0].getAttribute('aria-label')).toBe('1945, aller aux années 1940');
    expect($('.tl-map-bars').getAttribute('aria-hidden')).toBe('true');
    expect($('.tl-map-window').getAttribute('aria-hidden')).toBe('true');
    document.getElementById('tl-map').remove();
    expect(() => minimap.render(DECADES)).not.toThrow();
  });

  test('place : traits à la position et à la hauteur de leur année, décennies positionnées', () => {
    minimap.render(DECADES);
    minimap.place(LAYOUT);
    const bars = $$('.tl-map-bar');
    expect(bars).toHaveLength(4);
    expect(prop(bars[0], '--x')).toBe('31.250%');
    expect(prop(bars[0], '--h')).toBe('0.500');
    expect(prop(bars[2], '--h')).toBe('1.000');
    expect(bars.map(b => b.classList.contains('is-empty'))).toEqual([false, true, false, true]);
    const items = $$('.tl-map-decade').map(b => prop(b.parentElement, '--x'));
    expect(items).toEqual(['0.000%', '50.000%', '']); // 1960 absent de la mise en page
  });

  test('place : sans carte, sans mise en page ou piste vide, rien ; carte sans traits tolérée', () => {
    expect(() => minimap.place(LAYOUT)).not.toThrow(); // pas encore rendue
    minimap.render(DECADES);
    minimap.place(null);
    minimap.place({ ...LAYOUT, total: 0 });
    expect($$('.tl-map-bar')).toHaveLength(0);
    $('.tl-map-bars').remove();
    expect(() => minimap.place(LAYOUT)).not.toThrow();
    // Tous les nombres à zéro : le plus haut vaut 1, aucune division par zéro.
    $$('.tl-year').forEach(li => { li.dataset.count = '0'; });
    $('#tl-map').insertAdjacentHTML('afterbegin', '<div class="tl-map-bars"></div>');
    minimap.place(LAYOUT);
    expect(prop($('.tl-map-bar'), '--h')).toBe('0.000');
  });

  test('setWindow : fenêtre bornée à [0, 100] % ; sans carte, rien', () => {
    expect(() => minimap.setWindow(0, 1)).not.toThrow();
    minimap.render(DECADES);
    minimap.setWindow(0.25, 0.5);
    expect(prop($('.tl-map-window'), '--x')).toBe('25.000%');
    expect(prop($('.tl-map-window'), '--w')).toBe('50.000%');
    minimap.setWindow(-1, 3);
    expect(prop($('.tl-map-window'), '--x')).toBe('0.000%');
    expect(prop($('.tl-map-window'), '--w')).toBe('100.000%');
  });

  test('setYear : odomètre, époque, décennie active (aria-current)', () => {
    minimap.render(DECADES);
    minimap.setYear(1952, 1950);
    expect(ROLLING.setText).toHaveBeenCalledWith($('#tl-bar-year'), '1952');
    expect($('#tl-bar-year').textContent).toBe('1952');
    expect($('#tl-bar-era').textContent).toBe(era.getEra(1950).label);
    const [d40, d50] = $$('.tl-map-decade');
    expect(d50.classList.contains('active')).toBe(true);
    expect(d50.getAttribute('aria-current')).toBe('true');
    expect(d40.classList.contains('active')).toBe(false);
    expect(d40.hasAttribute('aria-current')).toBe(false);
    minimap.setYear(1941, 1940);
    expect(d40.getAttribute('aria-current')).toBe('true');
    expect(d50.hasAttribute('aria-current')).toBe(false);
  });

  test('setYear : idempotent ; l\'époque ne change qu\'avec la décennie', () => {
    minimap.render(DECADES);
    minimap.setYear(1952, 1950);
    ROLLING.setText.mockClear();
    minimap.setYear(1952, 1950);
    expect(ROLLING.setText).not.toHaveBeenCalled();
    $('#tl-bar-era').textContent = 'gardé';
    minimap.setYear(1953, 1950);
    expect($('#tl-bar-era').textContent).toBe('gardé');
    expect(ROLLING.setText).toHaveBeenCalledTimes(1);
    minimap.setYear(1953, null);
    expect($('#tl-bar-era').textContent).toBe('');
    minimap.setYear(1954, undefined);
    expect($('#tl-bar-era').textContent).toBe('');
  });

  test('setYear : sans odomètre, texte brut ; sans année ni époque, aucune erreur', () => {
    minimap.render(DECADES);
    window.VH.rollingNumber = undefined;
    minimap.setYear(1960, 1960);
    expect($('#tl-bar-year').textContent).toBe('1960');
    $('#tl-bar-year').remove();
    $('#tl-bar-era').remove();
    expect(() => minimap.setYear(1961, 1960)).not.toThrow();
  });

  test('render après setYear : année et décennie active reposées', () => {
    minimap.render(DECADES);
    minimap.setYear(1962, 1960);
    minimap.render(DECADES);
    expect($('.tl-map-decade.active').dataset.decade).toBe('1960');
    expect($('#tl-bar-year').textContent).toBe('1962');
  });

  test('décennie active : la barre défile pour la garder en vue (frise verticale)', () => {
    minimap.render(DECADES);
    const map = $('#tl-map');
    const item = $$('.tl-map-decade')[1].parentElement;
    Object.defineProperty(map, 'scrollWidth', { value: 300, configurable: true });
    Object.defineProperty(map, 'clientWidth', { value: 300, configurable: true });
    Object.defineProperty(map, 'scrollLeft', { value: 0, writable: true, configurable: true });
    Object.defineProperty(item, 'offsetLeft', { value: 500, configurable: true });
    Object.defineProperty(item, 'offsetWidth', { value: 50, configurable: true });
    minimap.setYear(1950, 1950);
    expect(map.scrollLeft).toBe(0); // tout tient : pas de défilement
    Object.defineProperty(map, 'scrollWidth', { value: 1000, configurable: true });
    minimap.setYear(1960, 1960);
    minimap.setYear(1950, 1950);
    expect(map.scrollLeft).toBe(500 - (300 - 50) / 2);
    // Bouton orphelin hors de la carte : ignoré.
    document.body.insertAdjacentHTML('beforeend', '<button class="tl-map-decade" data-decade="1990"></button>');
    map.remove();
    expect(() => minimap.setYear(1990, 1990)).not.toThrow();
  });

  test('clic sur une décennie : saut vers son chapitre ; clic ailleurs ignoré ; liée une seule fois', () => {
    const jump = jest.spyOn(frise, 'goToDecade').mockReturnValue(true);
    minimap.render(DECADES);
    minimap.render(DECADES); // nouveau rendu du filtre : pas de second écouteur
    $$('.tl-map-decade')[1].click();
    expect(jump).toHaveBeenCalledTimes(1);
    expect(jump).toHaveBeenCalledWith(1950);
    $('#tl-map').click();
    expect(jump).toHaveBeenCalledTimes(1);
  });

  describe('glisser sur la carte', () => {
    let map;
    let goTo;
    beforeEach(() => {
      minimap.render(DECADES);
      map = $('#tl-map');
      rects.set(map, box(100, 300));
      map.setPointerCapture = jest.fn();
      jest.spyOn(frise, 'isHorizontal').mockReturnValue(true);
      goTo = jest.spyOn(frise, 'goToFraction').mockImplementation(() => {});
    });

    test('appui : saut doux ; mouvement : la vue suit sans animation ; relâchement : fin', () => {
      const down = ptr('pointerdown', map, { x: 150 });
      expect(down.defaultPrevented).toBe(false);
      expect(map.setPointerCapture).toHaveBeenCalledWith(1);
      expect(map.classList.contains('is-scrubbing')).toBe(true);
      expect(goTo).toHaveBeenLastCalledWith(0.25, true);
      ptr('pointermove', map, { x: 400 }); // au-delà du bord : borné à 1
      expect(goTo).toHaveBeenLastCalledWith(1, false);
      ptr('pointermove', map, { x: 0 });
      expect(goTo).toHaveBeenLastCalledWith(0, false);
      ptr('pointermove', map, { x: 200, id: 2 }); // autre pointeur
      expect(goTo).toHaveBeenCalledTimes(3);
      ptr('pointerup', map, { id: 2 });
      expect(map.classList.contains('is-scrubbing')).toBe(true);
      ptr('pointerup', map);
      expect(map.classList.contains('is-scrubbing')).toBe(false);
      ptr('pointermove', map, { x: 200 });
      expect(goTo).toHaveBeenCalledTimes(3);
    });

    test('annulation du pointeur : fin du glisser ; capture refusée tolérée', () => {
      map.setPointerCapture = jest.fn(() => { throw new Error('non'); });
      ptr('pointerdown', map, { x: 150 });
      expect(map.classList.contains('is-scrubbing')).toBe(true);
      ptr('pointercancel', map);
      expect(map.classList.contains('is-scrubbing')).toBe(false);
    });

    test('appuis ignorés : bouton de décennie, bouton secondaire, frise verticale', () => {
      ptr('pointerdown', $$('.tl-map-decade')[0], { x: 150 });
      ptr('pointerdown', map, { x: 150, button: 2 });
      frise.isHorizontal.mockReturnValue(false);
      ptr('pointerdown', map, { x: 150 });
      expect(goTo).not.toHaveBeenCalled();
    });

    test('carte sans largeur : part nulle', () => {
      rects.set(map, box(100, 100));
      ptr('pointerdown', map, { x: 150 });
      expect(goTo).toHaveBeenLastCalledWith(0, true);
    });
  });

  describe('syncBarTop', () => {
    class FakeRO {
      constructor(cb) { this.cb = cb; FakeRO.last = this; this.observe = jest.fn(); }
    }
    const header = () => $('body > header');

    test('bas réel de l\'en-tête, suivi par un ResizeObserver en border-box ; menu ouvert : valeur gardée', () => {
      window.ResizeObserver = global.ResizeObserver = FakeRO;
      rects.set(header(), { bottom: 64 });
      minimap.syncBarTop();
      expect($('#tl-ruler').style.getPropertyValue('--tl-bar-top')).toBe('64px');
      expect(FakeRO.last.observe).toHaveBeenCalledWith(header(), { box: 'border-box' });
      rects.set(header(), { bottom: 90 });
      header().classList.add('menu-open');
      FakeRO.last.cb();
      expect($('#tl-ruler').style.getPropertyValue('--tl-bar-top')).toBe('64px');
      header().classList.remove('menu-open');
      FakeRO.last.cb();
      expect($('#tl-ruler').style.getPropertyValue('--tl-bar-top')).toBe('90px');
    });

    test('sans ResizeObserver : posée une fois ; sans en-tête ou barre : rien', () => {
      rects.set(header(), { bottom: 40 });
      minimap.syncBarTop();
      expect($('#tl-ruler').style.getPropertyValue('--tl-bar-top')).toBe('40px');
      header().remove();
      expect(() => minimap.syncBarTop()).not.toThrow();
      $('#tl-ruler').remove();
      expect(() => minimap.syncBarTop()).not.toThrow();
    });

    test('menu ouvert dès le départ : rien de posé', () => {
      header().classList.add('menu-open');
      minimap.syncBarTop();
      expect($('#tl-ruler').style.getPropertyValue('--tl-bar-top')).toBe('');
    });
  });

  test('parseHash : #1962, #y-1962, #ch-1960 ; le reste ignoré', () => {
    expect(minimap.parseHash('#1962')).toEqual({ year: 1962, decade: 1960 });
    expect(minimap.parseHash('#y-1962')).toEqual({ year: 1962, decade: 1960 });
    expect(minimap.parseHash('#ch-1960')).toEqual({ decade: 1960 });
    expect(minimap.parseHash('#ch-1965')).toEqual({ decade: 1960 });
    ['', '#', '#abc', '#12345', '#ch-', '#x-1960', undefined, null].forEach(h => {
      expect(minimap.parseHash(h)).toBeNull();
    });
  });

  test('jumpToHash : année, sinon décennie ; ancre inconnue ou cible absente → faux', () => {
    const year = jest.spyOn(frise, 'goToYear').mockReturnValue(true);
    const decade = jest.spyOn(frise, 'goToDecade').mockReturnValue(true);
    expect(minimap.jumpToHash('#1962')).toBe(true);
    expect(year).toHaveBeenCalledWith(1962, false);
    expect(decade).not.toHaveBeenCalled();
    year.mockReturnValue(false);
    expect(minimap.jumpToHash('#1962')).toBe(true);
    expect(decade).toHaveBeenCalledWith(1960, false);
    decade.mockClear();
    expect(minimap.jumpToHash('#ch-1950')).toBe(true);
    expect(decade).toHaveBeenCalledWith(1950, false);
    decade.mockReturnValue(false);
    expect(minimap.jumpToHash('#ch-1999')).toBe(false);
    expect(minimap.jumpToHash('#nimporte')).toBe(false);
  });
});

/* ====================================================================== */
/* keyboard                                                               */
/* ====================================================================== */

describe('keyboard', () => {
  test('keyAction : table des touches, rien pour les autres (même héritées)', () => {
    expect(keyboard.keyAction('ArrowRight')).toEqual(['year', 1]);
    expect(keyboard.keyAction('ArrowLeft')).toEqual(['year', -1]);
    ['ArrowDown', 'PageDown', ' '].forEach(k => expect(keyboard.keyAction(k)).toEqual(['decade', 1]));
    ['ArrowUp', 'PageUp'].forEach(k => expect(keyboard.keyAction(k)).toEqual(['decade', -1]));
    expect(keyboard.keyAction('Home')).toEqual(['edge', -1]);
    expect(keyboard.keyAction('End')).toEqual(['edge', 1]);
    expect(keyboard.keyAction('a')).toBeNull();
    expect(keyboard.keyAction('toString')).toBeNull();
  });

  test('isInteractive : champs, tiroir, Espace d\'un bouton ou d\'un lien', () => {
    document.body.innerHTML = `
      <input id="i"><select id="s"></select><textarea id="t"></textarea>
      <dialog id="d"><p id="dp"></p></dialog><div id="ce" contenteditable="true"></div>
      <div role="combobox" id="cb"></div><ul role="listbox"><li role="option" id="op"></li></ul>
      <button id="b"><span id="bs"></span></button><a id="a" href="#x">x</a><div id="plain"></div>`;
    const el = (id) => document.getElementById(id);
    ['i', 's', 't', 'dp', 'ce', 'cb', 'op'].forEach(id => {
      expect(keyboard.isInteractive(el(id), 'ArrowRight')).toBe(true);
    });
    expect(keyboard.isInteractive(el('b'), ' ')).toBe(true);
    expect(keyboard.isInteractive(el('bs'), ' ')).toBe(true);
    expect(keyboard.isInteractive(el('a'), ' ')).toBe(true);
    // Les flèches sur un bouton ou un lien appartiennent à la frise.
    expect(keyboard.isInteractive(el('b'), 'ArrowRight')).toBe(false);
    expect(keyboard.isInteractive(el('a'), 'ArrowDown')).toBe(false);
    expect(keyboard.isInteractive(el('plain'), ' ')).toBe(false);
    expect(keyboard.isInteractive(null, ' ')).toBe(false);
    expect(keyboard.isInteractive(window, ' ')).toBe(false);
  });

  describe('run', () => {
    test('année ou décennie : confié à la frise', () => {
      const step = jest.spyOn(frise, 'step').mockReturnValueOnce(true).mockReturnValueOnce(false);
      expect(keyboard.run(['year', 1])).toBe(true);
      expect(step).toHaveBeenLastCalledWith(1, 'year');
      expect(keyboard.run(['decade', -1])).toBe(false);
      expect(step).toHaveBeenLastCalledWith(-1, 'decade');
    });

    test('bouts en frise verticale : Début remonte la page, Fin laisse faire', () => {
      jest.spyOn(frise, 'isHorizontal').mockReturnValue(false);
      expect(keyboard.run(['edge', -1])).toBe(true);
      expect(window.scrollTo).toHaveBeenCalledWith({ top: 0, behavior: 'smooth' });
      window.scrollTo.mockClear();
      expect(keyboard.run(['edge', 1])).toBe(false);
      expect(window.scrollTo).not.toHaveBeenCalled();
    });

    test('bouts en frise horizontale : saut au bout, ou faux si on y est déjà', () => {
      jest.spyOn(frise, 'isHorizontal').mockReturnValue(true);
      const edge = jest.spyOn(frise, 'atEdge').mockReturnValue(true);
      const to = jest.spyOn(frise, 'scrollToX').mockImplementation(() => {});
      expect(keyboard.run(['edge', 1])).toBe(false);
      expect(to).not.toHaveBeenCalled();
      edge.mockReturnValue(false);
      expect(keyboard.run(['edge', -1])).toBe(true);
      expect(to).toHaveBeenLastCalledWith(0);
      expect(keyboard.run(['edge', 1])).toBe(true);
      expect(to).toHaveBeenLastCalledWith(Number.MAX_SAFE_INTEGER);
    });
  });

  describe('initKeyboard', () => {
    let step;
    beforeEach(() => {
      document.body.innerHTML = '<input id="champ"><button id="bouton"></button>';
      step = jest.spyOn(frise, 'step').mockReturnValue(true);
      keyboard.initKeyboard();
    });
    const press = (target, key, init = {}) => {
      const e = new window.KeyboardEvent('keydown', { key, bubbles: true, cancelable: true, ...init });
      target.dispatchEvent(e);
      return e;
    };

    test('touche utile suivie d\'effet : comportement natif empêché', () => {
      const e = press(document.body, 'ArrowRight');
      expect(step).toHaveBeenCalledWith(1, 'year');
      expect(e.defaultPrevented).toBe(true);
      expect(press($('#bouton'), 'ArrowDown').defaultPrevented).toBe(true);
    });

    test('rien à faire dans ce sens : la touche garde son effet natif', () => {
      step.mockReturnValue(false);
      expect(press(document.body, 'ArrowRight').defaultPrevented).toBe(false);
    });

    test('modificateurs, événement déjà traité, champ, Espace d\'un bouton, autre touche : ignorés', () => {
      ['altKey', 'ctrlKey', 'metaKey', 'shiftKey'].forEach(k => press(document.body, 'ArrowRight', { [k]: true }));
      press($('#champ'), 'ArrowRight');
      press($('#bouton'), ' ');
      press(document.body, 'a');
      const early = (e) => e.preventDefault();
      document.body.addEventListener('keydown', early, { once: true });
      press(document.body, 'ArrowRight');
      expect(step).not.toHaveBeenCalled();
    });
  });
});

/* ====================================================================== */
/* timeline.js — démarrage                                                */
/* ====================================================================== */

describe('timeline.js — démarrage', () => {
  const plane = (id, extra = {}) => ({
    id, name: `A${id}`, image_url: null, year: 1950, year_source: 'service', status: 'En service',
    units_built: 10, country_name: 'URSS', country_name_en: 'USSR', generation: 2,
    type_name: 'Chasseur', type_name_en: 'Fighter', ...extra,
  });
  const DECADES = [
    {
      decade: 1940, events: [],
      aircraft: [plane(1, { year: 1946, country_name: 'France', type_name: 'Bombardier' })],
    },
    { decade: 1950, events: [], aircraft: [plane(2, { year: 1951 }), plane(3, { year: 1955 })] },
  ];
  const WARS = [{ id: 1, slug: 'coree', name: 'Corée', start_year: 1950, end_year: 1953, era_decade: 1950 }];
  const ok = (payload) => () => Promise.resolve({ ok: true, json: () => Promise.resolve(payload) });

  function page() {
    document.body.innerHTML = `
      <header class="site-header"></header>
      <span id="tl-stat-events">0</span><span id="tl-stat-aircraft">0</span><span id="tl-stat-wars">0</span>
      <section id="tl-scroller"><div id="tl-chapters"></div></section>
      <div id="tl-head">
        <button type="button" id="tl-lens-toggle" aria-expanded="false"></button>
        <select id="tl-lens-nation"><option value="">Toutes</option></select>
        <select id="tl-lens-type"><option value="">Tous</option></select>
        <button type="button" id="tl-lens-reset" hidden></button>
        <p id="tl-lens-status"></p>
      </div>
      <nav id="tl-ruler"><span id="tl-bar-year">1945</span><span id="tl-bar-era"></span><div id="tl-map"></div></nav>
      <div id="tl-loading"></div>`;
    const s = $('#tl-scroller');
    const def = (el, name, value) => Object.defineProperty(el, name, { value, writable: true, configurable: true });
    def(s, 'scrollWidth', 1000);
    def(s, 'clientWidth', 400);
    def(s, 'scrollLeft', 0);
    def($('#tl-chapters'), 'scrollWidth', 1000);
    s.scrollTo = jest.fn(({ left }) => { s.scrollLeft = left; });
  }

  async function boot(fetchImpl, { url = '/timeline' } = {}) {
    jest.resetModules();
    window.history.replaceState(null, '', url);
    global.auth = { init: jest.fn(() => Promise.resolve()), fetchWithTimeout: jest.fn(fetchImpl) };
    global.showToast = jest.fn();
    const spy = jest.spyOn(document, 'addEventListener');
    require('../js/timeline');
    const onReady = spy.mock.calls.find(([type]) => type === 'DOMContentLoaded')[1];
    spy.mockRestore();
    await onReady();
  }

  class FakeRO {
    constructor(cb) { this.cb = cb; FakeRO.last = this; this.observe = jest.fn(); }
  }

  beforeEach(() => {
    page();
    delete window.VH.viewMorph;
    window.VH.rollingNumber = ROLLING;
  });
  afterEach(() => { delete global.showToast; delete window.VH.viewMorph; });

  const stat = (id) => document.getElementById(id).textContent;

  test('succès : chapitres, mini-carte, filtres, totaux, puis chargement masqué', async () => {
    window.ResizeObserver = global.ResizeObserver = FakeRO;
    rects.set($('body > header'), { bottom: 64 });
    await boot(ok({ decades: DECADES, wars: WARS }));
    expect(auth.init).toHaveBeenCalled();
    expect(auth.fetchWithTimeout).toHaveBeenCalledWith('/api/timeline');
    expect($$('.tl-chapter')).toHaveLength(2);
    expect($$('.tl-map-decade')).toHaveLength(2);
    expect($('#tl-ruler').style.getPropertyValue('--tl-bar-top')).toBe('64px');
    expect([...$('#tl-lens-nation').options].map(o => o.textContent))
      .toEqual(['Toutes', 'France (1)', 'URSS (2)']);
    expect($('#tl-lens-reset').hidden).toBe(true);
    expect($('#tl-lens-status').textContent).toBe('');
    expect($('#tl-stat-aircraft').textContent).toContain('3');
    expect($('#tl-stat-wars').textContent).toContain('1');
    expect($('#tl-loading').classList.contains('gone')).toBe(false);
    flushFrames();
    expect($('#tl-loading').classList.contains('gone')).toBe(true);
    expect($$('.tl-map-bar').length).toBe($$('.tl-year').length);
    expect($('#tl-wars').children).toHaveLength(1);
  });

  test('sans odomètre ni compteur : texte brut, élément absent toléré', async () => {
    window.VH.rollingNumber = undefined;
    $('#tl-stat-events').remove();
    await boot(ok({ decades: DECADES, wars: WARS }));
    expect(stat('tl-stat-aircraft')).toBe('3');
    expect(stat('tl-stat-wars')).toBe('1');
  });

  test('lien direct #1951 : saut sans animation une fois la piste mesurée', async () => {
    await boot(ok({ decades: DECADES, wars: WARS }), { url: '/timeline#1951' });
    const s = $('#tl-scroller');
    flushFrames();
    expect(s.scrollTo).toHaveBeenCalledWith(expect.objectContaining({ behavior: 'auto' }));
  });

  test('défilement : fenêtre et année de la mini-carte suivent la piste', async () => {
    await boot(ok({ decades: DECADES, wars: WARS }));
    flushFrames();
    jest.spyOn(ROLLING, 'setText').mockImplementation((el, t) => { el.textContent = t; });
    const s = $('#tl-scroller');
    s.scrollLeft = 500; // repère à 700
    s.dispatchEvent(new window.Event('scroll'));
    flushFrames();
    expect($('.tl-map-window').style.getPropertyValue('--x')).toBe('50.000%');
    expect($('#tl-bar-year').textContent).toMatch(/^19(4|5)\d$/);
    expect($('.tl-map-decade.active')).not.toBeNull();
  });

  test('frise verticale sans année visible : la mini-carte garde son année', async () => {
    await boot(ok({ decades: DECADES, wars: WARS }));
    flushFrames();
    horizontal = false;
    const setYear = jest.spyOn(minimap, 'setYear');
    window.dispatchEvent(new window.Event('scroll'));
    flushFrames();
    expect(setYear).not.toHaveBeenCalled();
  });

  test('clavier : → avance d\'une année et bloque le défilement natif', async () => {
    await boot(ok({ decades: DECADES, wars: WARS }));
    flushFrames();
    const e = new window.KeyboardEvent('keydown', { key: 'ArrowRight', bubbles: true, cancelable: true });
    document.body.dispatchEvent(e);
    expect(e.defaultPrevented).toBe(true);
    expect($('#tl-scroller').scrollTo).toHaveBeenCalled();
  });

  test('filtre : chapitres redessinés, URL et annonce mises à jour', async () => {
    await boot(ok({ decades: DECADES, wars: WARS }), { url: '/timeline?lang=en' });
    flushFrames();
    const nation = $('#tl-lens-nation');
    nation.value = 'URSS';
    nation.dispatchEvent(new window.Event('change'));
    expect($$('.tl-plane')).toHaveLength(2);
    expect(window.location.search).toBe('?lang=en&nation=URSS');
    expect($('#tl-lens-status').textContent).toBe('URSS : 2 appareils');
    expect($('#tl-lens-reset').hidden).toBe(false);
  });

  test('filtre lu dans l\'URL au démarrage', async () => {
    await boot(ok({ decades: DECADES, wars: WARS }), { url: '/timeline?type=Bombardier' });
    expect($('#tl-lens-type').value).toBe('Bombardier');
    expect($$('.tl-plane')).toHaveLength(1);
    expect($('#tl-lens-status').textContent).toBe('Bombardier : 1 appareils');
  });

  test('filtre : redessiné par VH.viewMorph quand il est disponible', async () => {
    window.VH.viewMorph = { swap: jest.fn(({ update }) => update()) };
    await boot(ok({ decades: DECADES, wars: WARS }));
    const nation = $('#tl-lens-nation');
    nation.value = 'France';
    nation.dispatchEvent(new window.Event('change'));
    expect(window.VH.viewMorph.swap).toHaveBeenCalledWith(expect.objectContaining({ root: $('#tl-chapters') }));
    expect($$('.tl-plane')).toHaveLength(1);
  });

  test('changement de langue : rendu refait', async () => {
    await boot(ok({ decades: DECADES, wars: WARS }));
    const render = jest.spyOn(window.VH.timeline.render, 'renderChapters');
    window.dispatchEvent(new window.Event('langChanged'));
    expect(render).toHaveBeenCalledTimes(1);
  });

  test('changement d\'ancre depuis la page : la piste suit le lien direct', async () => {
    await boot(ok({ decades: DECADES, wars: WARS }));
    const jump = jest.spyOn(window.VH.timeline.minimap, 'jumpToHash');
    window.history.replaceState(null, '', '/timeline#1962');
    window.dispatchEvent(new window.HashChangeEvent('hashchange'));
    expect(jump).toHaveBeenCalledWith('#1962');
  });

  test('redimensionnement : positions relues une fois par image', async () => {
    window.ResizeObserver = global.ResizeObserver = FakeRO;
    await boot(ok({ decades: DECADES, wars: WARS }));
    flushFrames();
    const measure = jest.spyOn(frise, 'measure');
    window.dispatchEvent(new window.Event('resize'));
    FakeRO.last.cb();
    expect(FakeRO.last.observe).toHaveBeenCalledWith($('#tl-chapters'));
    flushFrames();
    expect(measure).toHaveBeenCalledTimes(1);
  });

  test('attend la langue avant de rendre', async () => {
    jest.useFakeTimers({ doNotFake: ['requestAnimationFrame', 'cancelAnimationFrame'] });
    I18N.isLoaded = false;
    const done = jest.fn();
    jest.resetModules();
    global.auth = { init: () => Promise.resolve(), fetchWithTimeout: ok({ decades: DECADES, wars: [] }) };
    const spy = jest.spyOn(document, 'addEventListener');
    require('../js/timeline');
    const onReady = spy.mock.calls.find(([type]) => type === 'DOMContentLoaded')[1];
    spy.mockRestore();
    onReady().then(done);
    await jest.advanceTimersByTimeAsync(100);
    expect($('.tl-chapter')).toBeNull();
    I18N.t = (key) => `T:${key}`;
    I18N.isLoaded = true;
    await jest.advanceTimersByTimeAsync(30);
    expect(done).toHaveBeenCalled();
    expect($('.tl-panel-meta span').textContent).toBe('T:timeline.chapter_label · 01');
  });

  test('frise vide : message et chargement masqué', async () => {
    await boot(ok({ decades: [{ decade: 1950, events: [], aircraft: [] }], wars: WARS }));
    expect($('.tl-empty-msg').textContent).toBe('—');
    expect($('.tl-chapter')).toBeNull();
    expect($('#tl-loading').classList.contains('gone')).toBe(true);
  });

  test('frise vide : message traduit', async () => {
    I18N.t = (key) => (key === 'timeline.no_aircraft' ? 'Aucun appareil.' : key);
    await boot(ok({ decades: [] }));
    expect($('.tl-empty-msg').textContent).toBe('Aucun appareil.');
  });

  test('erreur réseau : message d\'erreur, toast et chargement masqué', async () => {
    await boot(() => Promise.resolve({ ok: false, status: 500 }));
    expect($('.tl-empty-msg').textContent).toBe('Erreur de chargement.');
    expect($('#tl-loading').classList.contains('gone')).toBe(true);
    expect(showToast).toHaveBeenCalledWith('Erreur de chargement.', 'error');
  });

  test('erreur réseau avec chapitres rendus par le serveur : ils restent, toast seul', async () => {
    $('#tl-chapters').innerHTML = '<section class="tl-chapter tl-chapter--ssr" id="ch-1950"><p>Texte serveur</p></section>';
    await boot(() => Promise.resolve({ ok: false, status: 503 }));
    expect($('.tl-chapter--ssr').textContent).toContain('Texte serveur');
    expect($('.tl-empty-msg')).toBeNull();
    expect(showToast).toHaveBeenCalledWith('Erreur de chargement.', 'error');
  });

  test('erreur sans showToast ni écran de chargement : message seul', async () => {
    $('#tl-loading').remove();
    jest.resetModules();
    global.auth = { init: () => Promise.resolve(), fetchWithTimeout: () => Promise.reject(new Error('timeout')) };
    delete global.showToast;
    const spy = jest.spyOn(document, 'addEventListener');
    require('../js/timeline');
    const onReady = spy.mock.calls.find(([type]) => type === 'DOMContentLoaded')[1];
    spy.mockRestore();
    await expect(onReady()).resolves.toBeUndefined();
    expect($('.tl-empty-msg').textContent).toBe('Erreur de chargement.');
  });
});

/* ====================================================================== */
/* lens                                                                   */
/* ====================================================================== */

describe('lens', () => {
  const OPTIONS = {
    nations: [
      { value: 'États-Unis', label: 'États-Unis', count: 1 },
      { value: 'France', label: 'France', count: 2 },
    ],
    types: [{ value: 'Chasseur', label: 'Chasseur', count: 3 }],
  };

  function page({ cselect = false } = {}) {
    const nation = '<select id="tl-lens-nation"><option value="">Toutes les nations</option><option value="old">Ancienne</option></select>';
    document.body.innerHTML = `
      <div id="tl-head">
        <button type="button" id="tl-lens-toggle" aria-expanded="false"></button>
        <div id="tl-lens">
          ${cselect ? `<div class="cselect"><div role="combobox" tabindex="0" id="combo"></div>${nation}</div>` : nation}
          <select id="tl-lens-type"><option value="">Tous les types</option></select>
          <button type="button" id="tl-lens-reset" hidden></button>
        </div>
        <p id="tl-lens-status"></p>
      </div>`;
  }

  const $ = (id) => document.getElementById(id);
  function choose(id, value) {
    $(id).value = value;
    $(id).dispatchEvent(new window.Event('change'));
  }

  beforeEach(() => page());

  test('fillSelect : première option gardée, « libellé (nombre) », valeur posée', () => {
    lens.fillSelect($('tl-lens-nation'), OPTIONS.nations, 'France');
    const opts = [...$('tl-lens-nation').options];
    expect(opts.map(o => [o.value, o.textContent])).toEqual([
      ['', 'Toutes les nations'], ['États-Unis', 'États-Unis (1)'], ['France', 'France (2)'],
    ]);
    expect($('tl-lens-nation').value).toBe('France');
    lens.fillSelect($('tl-lens-nation'), OPTIONS.nations, null);
    expect($('tl-lens-nation').value).toBe('');
  });

  test('fillSelect : liste sans option initiale ou absente', () => {
    const select = document.createElement('select');
    lens.fillSelect(select, OPTIONS.types, 'Chasseur');
    expect([...select.options].map(o => o.value)).toEqual(['Chasseur']);
    expect(() => lens.fillSelect(null, OPTIONS.types, null)).not.toThrow();
  });

  test('withLabels : libellés affichés, null si valeur inconnue ou absente', () => {
    expect(lens.withLabels({ nation: 'France', type: 'Chasseur' }, OPTIONS)).toEqual({
      nation: 'France', type: 'Chasseur', nationLabel: 'France', typeLabel: 'Chasseur',
    });
    expect(lens.withLabels({ nation: 'Atlantide', type: '' }, OPTIONS)).toEqual({
      nation: 'Atlantide', type: null, nationLabel: null, typeLabel: null,
    });
  });

  test('urlFor : filtre reflété, ?lang= et ancre conservés, anciens paramètres remplacés', () => {
    const loc = { pathname: '/timeline', search: '?lang=en&nation=Inde&type=X', hash: '#1962' };
    expect(lens.urlFor({ nation: 'France', type: null }, loc)).toBe('/timeline?lang=en&nation=France#1962');
    expect(lens.urlFor({ nation: null, type: null }, { pathname: '/timeline', search: '?nation=Inde', hash: '' }))
      .toBe('/timeline');
    window.history.replaceState(null, '', '/timeline?lang=en');
    expect(lens.urlFor({ nation: null, type: 'Chasseur' })).toBe('/timeline?lang=en&type=Chasseur');
  });

  test('syncUrl : window.history.replaceState, erreur ignorée', () => {
    const spy = jest.spyOn(window.history, 'replaceState');
    lens.syncUrl({ nation: 'France', type: null });
    expect(spy).toHaveBeenLastCalledWith(null, '', '/timeline?nation=France');
    spy.mockImplementation(() => { throw new Error('SecurityError'); });
    expect(() => lens.syncUrl({ nation: null, type: null })).not.toThrow();
  });

  test('init : listes remplies avec les nombres, filtre initial appliqué et renvoyé enrichi', () => {
    const onChange = jest.fn();
    const out = lens.init(OPTIONS, { nation: 'France', type: null }, onChange);
    expect(out).toEqual({ nation: 'France', type: null, nationLabel: 'France', typeLabel: null });
    expect([...$('tl-lens-nation').options].map(o => o.textContent))
      .toEqual(['Toutes les nations', 'États-Unis (1)', 'France (2)']);
    expect([...$('tl-lens-type').options].map(o => o.textContent)).toEqual(['Tous les types', 'Chasseur (3)']);
    expect($('tl-lens-nation').value).toBe('France');
    expect($('tl-lens-reset').hidden).toBe(false);
    expect($('tl-head').classList.contains('is-filtered')).toBe(true);
    expect(onChange).not.toHaveBeenCalled();
  });

  test('init sans filtre : bouton « Tout afficher » masqué', () => {
    lens.init(OPTIONS, { nation: null, type: null }, jest.fn());
    expect($('tl-lens-reset').hidden).toBe(true);
    expect($('tl-head').classList.contains('is-filtered')).toBe(false);
  });

  test('changement : onChange avec libellés, URL mise à jour (?lang= et ancre gardés)', () => {
    window.history.replaceState(null, '', '/timeline?lang=en#ch-1960');
    const onChange = jest.fn();
    lens.init(OPTIONS, { nation: null, type: null }, onChange);
    choose('tl-lens-nation', 'États-Unis');
    expect(onChange).toHaveBeenLastCalledWith({
      nation: 'États-Unis', type: null, nationLabel: 'États-Unis', typeLabel: null,
    });
    expect(window.location.pathname + window.location.search + window.location.hash)
      .toBe('/timeline?lang=en&nation=%C3%89tats-Unis#ch-1960');
    expect($('tl-lens-reset').hidden).toBe(false);

    choose('tl-lens-type', 'Chasseur');
    expect(onChange).toHaveBeenLastCalledWith(expect.objectContaining({ nation: 'États-Unis', type: 'Chasseur', typeLabel: 'Chasseur' }));
    expect(new window.URLSearchParams(window.location.search).get('type')).toBe('Chasseur');
    expect(onChange).toHaveBeenCalledTimes(2);
  });

  test('« Tout afficher » : listes vidées, filtre retiré de l\'URL, focus sur la liste des nations', () => {
    window.history.replaceState(null, '', '/timeline?nation=France&type=Chasseur');
    const onChange = jest.fn();
    lens.init(OPTIONS, { nation: 'France', type: 'Chasseur' }, onChange);
    $('tl-lens-reset').click();
    expect($('tl-lens-nation').value).toBe('');
    expect($('tl-lens-type').value).toBe('');
    expect(onChange).toHaveBeenCalledWith({ nation: null, type: null, nationLabel: null, typeLabel: null });
    expect(window.location.search).toBe('');
    expect($('tl-lens-reset').hidden).toBe(true);
    expect($('tl-head').classList.contains('is-filtered')).toBe(false);
    expect(document.activeElement).toBe($('tl-lens-nation'));
  });

  test('« Tout afficher » : focus sur le déclencheur de la liste personnalisée', () => {
    page({ cselect: true });
    lens.init(OPTIONS, { nation: 'France', type: null }, jest.fn());
    $('tl-lens-reset').click();
    expect(document.activeElement).toBe($('combo'));
  });

  test('bascule mobile : aria-expanded et .lens-open, liée une seule fois', () => {
    lens.init(OPTIONS, { nation: null, type: null }, jest.fn());
    lens.init(OPTIONS, { nation: null, type: null }, jest.fn()); // nouveau rendu : pas de second écouteur
    const toggle = $('tl-lens-toggle');
    toggle.click();
    expect(toggle.getAttribute('aria-expanded')).toBe('true');
    expect($('tl-head').classList.contains('lens-open')).toBe(true);
    toggle.click();
    expect(toggle.getAttribute('aria-expanded')).toBe('false');
    expect($('tl-head').classList.contains('lens-open')).toBe(false);
  });

  test('init sans aucun contrôle : aucune erreur', () => {
    document.body.innerHTML = '';
    const out = lens.init(OPTIONS, { nation: 'France', type: null }, jest.fn());
    expect(out.nationLabel).toBe('France');
  });

  test('reset sans liste des types : seule la nation est vidée', () => {
    $('tl-lens-type').remove();
    const onChange = jest.fn();
    lens.init(OPTIONS, { nation: 'France', type: null }, onChange);
    $('tl-lens-reset').click();
    expect(onChange).toHaveBeenCalledWith({ nation: null, type: null, nationLabel: null, typeLabel: null });
  });

  test('reset sans liste des nations : type vidé, pas de focus', () => {
    $('tl-lens-nation').remove();
    const onChange = jest.fn();
    lens.init(OPTIONS, { nation: null, type: 'Chasseur' }, onChange);
    $('tl-lens-reset').click();
    expect($('tl-lens-type').value).toBe('');
    expect(onChange).toHaveBeenCalledWith({ nation: null, type: null, nationLabel: null, typeLabel: null });
  });

  test('announce : résumé du filtre (repli), vide sans filtre, région absente tolérée', () => {
    const live = $('tl-lens-status');
    lens.announce({ nation: 'France', type: 'Chasseur', nationLabel: 'France', typeLabel: 'Chasseur' }, 3);
    expect(live.textContent).toBe('France · Chasseur : 3 appareils');
    lens.announce({ nation: 'France', nationLabel: 'France' }, 2);
    expect(live.textContent).toBe('France : 2 appareils');
    lens.announce({ nation: null, type: null }, 9);
    expect(live.textContent).toBe('');
    live.remove();
    expect(() => lens.announce({ nation: 'France' }, 1)).not.toThrow();
  });

  test('announce : texte traduit avec ses paramètres', () => {
    I18N.t = (key, p) => `${p.lens} — ${p.n} aircraft`;
    lens.announce({ type: 'Chasseur', typeLabel: 'Fighter' }, 4);
    expect($('tl-lens-status').textContent).toBe('Fighter — 4 aircraft');
  });
});
