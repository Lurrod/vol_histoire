/**
 * Tests — VH.home.frise (js/home/frise.js) : frise des conflits, couloirs,
 * axe des décennies, étiquettes serrées, bulle au survol / au focus.
 */

// Date figée : le bord droit de la frise est « l'an prochain » (2027 ici).
const NOW = new Date('2026-12-07T12:00:00Z');
const TO = 2027;

let frise;
let resizeCb;

function boot({ withResize = true } = {}) {
  jest.resetModules();
  document.body.innerHTML = `
    <section id="sec"><div class="lp-frise__scroll">
      <div class="lp-frise__chart" id="lp-frise">
        <ol class="lp-frise__axis"></ol>
        <ol class="lp-frise__lanes"></ol>
        <div class="lp-frise__tip" hidden></div>
      </div></div></section>`;
  window.i18n = { currentLang: 'fr', isLoaded: true, t: (key, params) => key + (params ? JSON.stringify(params) : '') };
  window.VH = {};
  resizeCb = null;
  if (withResize) {
    window.ResizeObserver = function RO(cb) { resizeCb = cb; this.observe = jest.fn(); };
  } else {
    delete window.ResizeObserver;
  }
  require('../js/home/home-data');
  frise = require('../js/home/frise');
}

const war = (slug, start, end, extra = {}) => ({ slug, name: 'Guerre ' + slug, start_year: start, end_year: end, count: 12, ...extra });
const bars = () => Array.from(document.querySelectorAll('.lp-frise__bar'));
const css = (node, prop) => node.style.getPropertyValue(prop);

beforeEach(() => { jest.useFakeTimers({ now: NOW }); });
afterEach(() => {
  jest.useRealTimers();
  jest.restoreAllMocks();
  delete window.ResizeObserver;
  delete window.i18n;
});

describe('frise — calcul', () => {
  test('pct : 0 % en 1945, 100 % au bord droit', () => {
    boot();
    expect(frise.pct(1945, TO)).toBe(0);
    expect(frise.pct(TO, TO)).toBe(100);
    expect(frise.pct(1986, TO)).toBe(50);
  });

  test('lanes : couloir libre le plus bas, deux ans d\'écart minimum', () => {
    boot();
    const placed = frise.lanes([war('c', 1955, 1960), war('a', 1950, 1953), war('b', 1951, 1955)], TO);
    expect(placed.map((p) => [p.war.slug, p.lane])).toEqual([['a', 0], ['b', 1], ['c', 0]]);
    // Fin 1953 + 2 = 1955 : un début en 1954 ne peut pas partager le couloir.
    const tight = frise.lanes([war('a', 1950, 1953), war('b', 1954, 1956)], TO);
    expect(tight.map((p) => p.lane)).toEqual([0, 1]);
  });

  test('lanes : sans date de début, un conflit est écarté', () => {
    boot();
    const placed = frise.lanes([war('x', null, 1990), war('y', undefined, null), war('ok', 1960, 1962)], TO);
    expect(placed.map((p) => p.war.slug)).toEqual(['ok']);
  });

  test('lanes : à début égal, le plus long d\'abord ; un conflit en cours est le plus long', () => {
    boot();
    const placed = frise.lanes([war('court', 1990, 1991), war('long', 1990, 2000), war('ouvert', 1990, null)], TO);
    expect(placed.map((p) => p.war.slug)).toEqual(['ouvert', 'long', 'court']);
    expect(placed.map((p) => p.lane)).toEqual([0, 1, 2]);
  });

  test('lanes : un conflit en cours bloque son couloir jusqu\'au bord', () => {
    boot();
    const placed = frise.lanes([war('ouvert', 2000, null), war('apres', 2020, 2022)], TO);
    expect(placed.map((p) => p.lane)).toEqual([0, 1]);
  });

  test('lanes ne modifie pas la liste reçue', () => {
    boot();
    const input = [war('b', 1960, 1961), war('a', 1950, 1951)];
    frise.lanes(input, TO);
    expect(input.map((w) => w.slug)).toEqual(['b', 'a']);
  });
});

describe('frise — rendu', () => {
  test('axe : une graduation par décennie de 1950 à 2020', () => {
    boot();
    frise.render([war('a', 1950, 1953)]);
    const ticks = Array.from(document.querySelectorAll('.lp-frise__axis li'));
    expect(ticks.map((t) => t.textContent)).toEqual(['1950', '1960', '1970', '1980', '1990', '2000', '2010', '2020']);
    expect(css(ticks[0], '--x')).toBe(frise.pct(1950, TO) + '%');
  });

  test('barre : lien, nom, position, largeur et couloir', () => {
    boot();
    frise.render([war('coree', 1950, 1953, { name: 'Guerre de Corée', count: 3 })]);
    const [link] = bars();
    expect(link.getAttribute('href')).toBe('/conflits/coree');
    expect(link.querySelector('.lp-frise__label').textContent).toBe('Guerre de Corée');
    expect(link.getAttribute('aria-label')).toBe('Guerre de Corée, 1950–1953 · home.lp.aircraft_count{"n":"3"}');
    expect(link.dataset.name).toBe('Guerre de Corée');
    expect(css(link, '--x')).toBe(frise.pct(1950, TO) + '%');
    // La barre couvre l'année de fin comprise.
    expect(css(link, '--w')).toBe((frise.pct(1954, TO) - frise.pct(1950, TO)) + '%');
    expect(css(link, '--lane')).toBe('0');
    expect(link.classList.contains('is-open')).toBe(false);
  });

  test('conflit en cours : classe is-open, bord droit de la frise', () => {
    boot();
    frise.render([war('ukraine', 2022, null, { count: 1 })]);
    const [link] = bars();
    expect(link.classList.contains('is-open')).toBe(true);
    expect(css(link, '--w')).toBe((100 - frise.pct(2022, TO)) + '%');
    expect(link.dataset.meta).toBe('home.lp.since{"year":2022} · home.lp.aircraft_count_one{"n":"1"}');
  });

  test('--lanes = nombre de couloirs utilisés', () => {
    boot();
    frise.render([war('a', 1950, 1953), war('b', 1951, 1955), war('c', 1952, 1956)]);
    expect(css(document.getElementById('lp-frise'), '--lanes')).toBe('3');
  });

  test('un nom hostile reste du texte', () => {
    boot();
    frise.render([war('x', 1960, 1961, { name: '<b>x</b>' })]);
    expect(document.querySelector('.lp-frise__label').textContent).toBe('<b>x</b>');
    expect(document.querySelectorAll('.lp-frise__label b')).toHaveLength(0);
  });

  test('aucun conflit exploitable : section masquée', () => {
    boot();
    frise.render([war('x', null, null)]);
    expect(document.getElementById('sec').hidden).toBe(true);
    boot();
    frise.render(undefined);
    expect(document.getElementById('sec').hidden).toBe(true);
    expect(bars()).toHaveLength(0);
  });

  test('graphique absent : ne plante pas', () => {
    boot();
    document.getElementById('lp-frise').remove();
    expect(() => frise.render([war('a', 1950, 1953)])).not.toThrow();
  });
});

describe('frise — étiquettes serrées', () => {
  function sizes(scrollWidth, clientWidth) {
    jest.spyOn(window.HTMLElement.prototype, 'scrollWidth', 'get').mockReturnValue(scrollWidth);
    jest.spyOn(window.HTMLElement.prototype, 'clientWidth', 'get').mockReturnValue(clientWidth);
  }

  test('le nom qui tient (marge de 12 px) reste dans la barre', () => {
    boot();
    sizes(80, 100);
    frise.render([war('a', 1950, 1953)]);
    expect(bars()[0].classList.contains('is-tight')).toBe(false);
  });

  test('le nom trop long passe dans la bulle seule', () => {
    boot();
    sizes(95, 100);
    frise.render([war('a', 1950, 1953)]);
    expect(bars()[0].classList.contains('is-tight')).toBe(true);
  });

  test('redimensionnement : les étiquettes sont recalculées', () => {
    boot();
    sizes(80, 100);
    frise.render([war('a', 1950, 1953)]);
    jest.restoreAllMocks();
    sizes(200, 100);
    resizeCb();
    expect(bars()[0].classList.contains('is-tight')).toBe(true);
  });

  test('sans ResizeObserver : rendu correct', () => {
    boot({ withResize: false });
    frise.render([war('a', 1950, 1953)]);
    expect(bars()).toHaveLength(1);
  });
});

describe('frise — bulle', () => {
  function rect(left, top, width, height) {
    return { left, top, width, height, right: left + width, bottom: top + height };
  }

  function setup() {
    boot();
    frise.render([war('a', 1950, 1953, { name: 'Guerre A', count: 4 })]);
    const [link] = bars();
    const tip = document.querySelector('.lp-frise__tip');
    jest.spyOn(document.getElementById('lp-frise'), 'getBoundingClientRect').mockReturnValue(rect(100, 50, 800, 300));
    return { link, tip };
  }

  const over = (node) => node.dispatchEvent(new window.Event('pointerover', { bubbles: true }));

  test('survol : nom et repères dans la bulle, centrée sur la barre', () => {
    const { link, tip } = setup();
    jest.spyOn(link, 'getBoundingClientRect').mockReturnValue(rect(400, 120, 100, 20));
    over(link);
    expect(tip.hidden).toBe(false);
    expect(tip.querySelector('strong').textContent).toBe('Guerre A');
    expect(tip.querySelector('span').textContent).toBe('1950–1953 · home.lp.aircraft_count{"n":"4"}');
    expect(css(tip, '--tx')).toBe('350px');
    expect(css(tip, '--ty')).toBe('70px');
  });

  test('survol d\'un enfant de la barre : la barre est retrouvée', () => {
    const { link, tip } = setup();
    jest.spyOn(link, 'getBoundingClientRect').mockReturnValue(rect(400, 120, 100, 20));
    over(link.querySelector('.lp-frise__label'));
    expect(tip.hidden).toBe(false);
  });

  test('la bulle ne sort pas du graphique (110 px de marge de chaque côté)', () => {
    const { link, tip } = setup();
    const spy = jest.spyOn(link, 'getBoundingClientRect').mockReturnValue(rect(100, 120, 20, 20));
    over(link);
    expect(css(tip, '--tx')).toBe('110px');
    spy.mockReturnValue(rect(880, 120, 20, 20));
    over(link);
    expect(css(tip, '--tx')).toBe('690px');
  });

  test('focus clavier affiche, la sortie de focus et du pointeur masquent', () => {
    const { link, tip } = setup();
    jest.spyOn(link, 'getBoundingClientRect').mockReturnValue(rect(400, 120, 100, 20));
    link.dispatchEvent(new window.Event('focusin', { bubbles: true }));
    expect(tip.hidden).toBe(false);
    link.dispatchEvent(new window.Event('focusout', { bubbles: true }));
    expect(tip.hidden).toBe(true);
    over(link);
    expect(tip.hidden).toBe(false);
    document.querySelector('.lp-frise__lanes').dispatchEvent(new window.Event('pointerleave'));
    expect(tip.hidden).toBe(true);
  });

  test('survol de la liste elle-même (hors barre) : rien ne s\'affiche', () => {
    const { tip } = setup();
    const list = document.querySelector('.lp-frise__lanes');
    over(list);
    list.dispatchEvent(new window.Event('focusin', { bubbles: true }));
    expect(tip.hidden).toBe(true);
  });
});
