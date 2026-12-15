/**
 * Tests — VH.home.links (js/home/bento-links.js) : col entre le compteur et
 * les générations, épaulement entre constructeurs et décennies, montage.
 */

const GAP = 17;
const R = 14;

let links;

beforeEach(() => {
  jest.resetModules();
  window.VH = {};
  links = require('../js/home/bento-links');
});

const subpaths = (d) => (d.match(/M/g) || []).length;
const curves = (d) => (d.match(/C/g) || []).length;

describe('links — col', () => {
  test('neckOn : centré, borné ; bord trop court → null', () => {
    const neck = links.neckOn(0, 300, R);
    expect(neck.c).toBe(150);
    expect(neck.e - neck.s).toBeCloseTo(0.22 * 300 + 28);
    const wide = links.neckOn(0, 2000, R);
    expect(wide.e - wide.s).toBe(120 + 28);
    expect(links.neckOn(0, 60, R)).toBeNull();
  });

  test('cases empilées : un seul contour, le col se resserre au milieu de la gouttière', () => {
    const d = links.neckPath({ x: 0, y: 0, w: 300, h: 200 }, { x: 0, y: 217, w: 300, h: 200 }, R, GAP);
    expect(subpaths(d)).toBe(1);
    expect(curves(d)).toBe(4);
    expect(d).toContain('L197 200 C189.3 200');
    expect(d).toContain('183 208.5');
    expect(d).toContain('117 208.5');
    expect(d.endsWith('Z')).toBe(true);
  });

  test('cases côte à côte : col dans la gouttière verticale', () => {
    const d = links.neckPath({ x: 0, y: 0, w: 300, h: 300 }, { x: 317, y: 0, w: 300, h: 300 }, R, GAP);
    expect(subpaths(d)).toBe(1);
    expect(curves(d)).toBe(4);
    expect(d).toContain('L300 103 C300 110.7');
    expect(d).toContain('308.5 117');
    expect(d).toContain('308.5 183');
  });

  test('cases non voisines ou bord trop court : null', () => {
    expect(links.neckPath({ x: 0, y: 0, w: 300, h: 200 }, { x: 0, y: 300, w: 300, h: 200 }, R, GAP)).toBeNull();
    expect(links.neckPath({ x: 0, y: 0, w: 300, h: 50 }, { x: 317, y: 0, w: 300, h: 50 }, R, GAP)).toBeNull();
  });
});

describe('links — épaulement', () => {
  const makers = { x: 900, y: 0, w: 300, h: 500 };
  const decades = { x: 0, y: 517, w: 1200, h: 250 };

  test('base plus large : toute la largeur fusionne, congé creux à l\'angle rentrant', () => {
    const d = links.shoulderPath(makers, decades, R, GAP);
    expect(subpaths(d)).toBe(1);
    // Bord droit continu : aucun coin entre les deux cases.
    expect(d).toContain('L1200 753');
    expect(d).toContain('L872 517 A28 28 0 0 0 900 489');
    expect(d).not.toContain('C');
  });

  test('même largeur : seule la partie droite fusionne, la gouttière se ferme en U', () => {
    const top = { x: 0, y: 0, w: 800, h: 400 };
    const base = { x: 0, y: 417, w: 800, h: 200 };
    const d = links.shoulderPath(top, base, R, GAP);
    // Fusion sur 40 % de la largeur (320 px) à partir du coin droit.
    expect(d).toContain('L466 417 C477 417');
    expect(d).toContain('486 408.5');
    expect(d).toContain('L14 400');
    // Case étroite : fusion bornée à 120 px.
    expect(links.shoulderPath({ ...top, w: 200 }, { ...base, w: 200 }, R, GAP)).toContain('L66 417');
  });

  test('dispositions inadaptées : null', () => {
    expect(links.shoulderPath(makers, { ...decades, w: 1100 }, R, GAP)).toBeNull(); // bords droits décalés
    expect(links.shoulderPath(makers, { ...decades, y: 600 }, R, GAP)).toBeNull(); // pas voisines
    expect(links.shoulderPath({ ...makers, x: 0, w: 1200 }, { ...decades, x: 100, w: 1100 }, R, GAP)).toBeNull(); // dessus plus large
    expect(links.shoulderPath({ ...makers, h: 40 }, decades, R, GAP)).toBeNull(); // trop basse
    expect(links.shoulderPath({ x: 0, y: 0, w: 140, h: 400 }, { x: 0, y: 417, w: 140, h: 200 }, R, GAP)).toBeNull(); // trop étroite
  });
});

describe('links — montage', () => {
  // Disposition « bureau » réduite : compteur au-dessus des générations,
  // constructeurs à droite, décennies dessous sur toute la largeur.
  const BOXES = {
    grid: { left: 100, top: 50, width: 617, height: 684 },
    count: { left: 100, top: 50, width: 300, height: 250 },
    gens: { left: 100, top: 317, width: 300, height: 250 },
    makers: { left: 417, top: 50, width: 300, height: 517 },
    decades: { left: 100, top: 584, width: 617, height: 150 },
  };

  let observed;
  let frames;

  const box = (b) => () => ({ ...b, right: b.left + b.width, bottom: b.top + b.height });

  function page({ tiles = ['count', 'gens', 'makers', 'decades'], observer = true } = {}) {
    document.body.innerHTML = '<div class="lp-bento__grid"><a class="lp-tile lp-tile--photo"></a>'
      + tiles.map((k) => `<div class="lp-tile" data-link="${k}"></div>`).join('') + '</div>';
    const grid = document.querySelector('.lp-bento__grid');
    grid.getBoundingClientRect = box(BOXES.grid);
    grid.style.columnGap = '16px';
    grid.querySelectorAll('[data-link]').forEach((t) => {
      t.getBoundingClientRect = box(BOXES[t.dataset.link]);
      t.style.borderTopLeftRadius = '14px';
    });
    observed = [];
    frames = [];
    window.requestAnimationFrame = (cb) => { frames.push(cb); return frames.length; };
    if (observer) {
      window.ResizeObserver = function RO(cb) {
        this.cb = cb;
        this.observe = (node) => observed.push(node);
        observed.ro = this;
      };
    } else {
      delete window.ResizeObserver;
    }
    return grid;
  }

  afterEach(() => { delete window.ResizeObserver; });

  test('pose le SVG derrière les cases : deux pièces, la photo reste seule', () => {
    const grid = page();
    links.mount(grid);
    const svg = grid.firstElementChild;
    expect(svg.getAttribute('class')).toBe('lp-links');
    expect(svg.getAttribute('aria-hidden')).toBe('true');
    expect(svg.getAttribute('viewBox')).toBe('0 0 617 684');
    const d = svg.querySelector('.lp-links__shape').getAttribute('d');
    expect(subpaths(d)).toBe(2);
    expect(d).toContain('A28 28 0 0 0');
    expect(grid.querySelectorAll('.is-fused')).toHaveLength(4);
    expect(grid.querySelector('.lp-tile--photo').classList.contains('is-fused')).toBe(false);
  });

  test('redessine une fois par image ; une liaison devenue impossible s\'efface', () => {
    const grid = page();
    links.mount(grid);
    expect(observed).toHaveLength(5);
    BOXES.decades.top = 700;
    observed.ro.cb();
    observed.ro.cb();
    expect(frames).toHaveLength(1);
    frames[0]();
    expect(subpaths(grid.querySelector('.lp-links__shape').getAttribute('d'))).toBe(1);
    expect(grid.querySelector('[data-link="decades"]').classList.contains('is-fused')).toBe(false);
    expect(grid.querySelector('[data-link="count"]').classList.contains('is-fused')).toBe(true);
    observed.ro.cb();
    expect(frames).toHaveLength(2);
    BOXES.decades.top = 584;
  });

  test('aucune paire complète : pas de tracé, cases intactes', () => {
    const grid = page({ tiles: ['count', 'makers'] });
    links.mount(grid);
    expect(grid.querySelector('.lp-links__shape').hasAttribute('d')).toBe(false);
    expect(grid.querySelectorAll('.is-fused')).toHaveLength(0);
  });

  test('sans ResizeObserver : un seul tracé ; montage idempotent ; garde-fous', () => {
    const grid = page({ observer: false });
    links.mount(grid);
    links.mount(grid);
    expect(grid.querySelectorAll('.lp-links')).toHaveLength(1);
    expect(() => links.mount(null)).not.toThrow();
    const lone = page({ tiles: ['count'] });
    links.mount(lone);
    expect(lone.querySelector('.lp-links')).toBeNull();
  });

  test('sans écart ni rayon lisibles : aucune liaison, pas d\'erreur', () => {
    const grid = page();
    grid.style.columnGap = '';
    grid.querySelectorAll('[data-link]').forEach((t) => { t.style.borderTopLeftRadius = ''; });
    links.mount(grid);
    expect(grid.querySelectorAll('.is-fused')).toHaveLength(0);
  });
});
