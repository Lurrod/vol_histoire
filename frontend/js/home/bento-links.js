/* VH.home.links — relie deux paires de cases du bento, chacune à sa façon.
 *
 *   - col (compteur ↔ générations) : un pont traverse la gouttière en se
 *     resserrant au milieu, comme une goutte étirée ;
 *   - épaulement (constructeurs ↔ décennies) : les deux cases fusionnent par
 *     leur bord droit commun, l'angle rentrant adouci par un grand congé
 *     creux, comme découpées dans une même tôle.
 *
 * La photo reste seule. Idée de cases reliées reprise de la section « Tout
 * pour créer tes shorts » de shortcrew.fr, sans code repris. Un SVG décoratif
 * derrière les cases dessine le contour de chaque paire ; le fond et le filet
 * de ces cases passent alors au SVG (classe .is-fused). Une liaison
 * impossible dans la mise en page courante est omise et ses cases gardent
 * leur aspect ; sans JS, rien ne change. La géométrie se relit à chaque
 * changement de taille (ResizeObserver). */
(function () {
  'use strict';

  const root = typeof window !== 'undefined' ? window : globalThis;
  root.VH = root.VH || {};
  root.VH.home = root.VH.home || {};

  const SVG_NS = 'http://www.w3.org/2000/svg';

  /** Col : creux de chaque côté (px), largeur au plus étroit (part du bord commun, bornée). */
  const NECK_PINCH = 14;
  const NECK_RATIO = 0.22;
  const NECK_MIN = 40;
  const NECK_MAX = 120;
  /** Épaulement : rayon du congé creux, creux du U quand les bords gauches s'alignent (px). */
  const FILLET = 28;
  const SHOULDER_PINCH = 20;
  /** Part du bord fusionnée quand les deux cases ont la même largeur, bornée (px). */
  const FUSE_RATIO = 0.4;
  const FUSE_MIN = 120;
  const FUSE_MAX = 360;
  /** Écart toléré entre la gouttière mesurée et celle de la grille ; alignement des bords. */
  const TOLERANCE = 2;
  /** Tangentes des courbes de Bézier (≈ quart de cercle). */
  const K = 0.55;

  const round = (v) => Math.round(v * 100) / 100;
  const pt = (p) => round(p[0]) + ' ' + round(p[1]);
  const right = (r) => r.x + r.w;
  const bottom = (r) => r.y + r.h;
  const arc = (R, to, sweep) => `A${round(R)} ${round(R)} 0 0 ${sweep === undefined ? 1 : sweep} ${pt(to)}`;

  /**
   * Col de `from` (bord de départ) à `to` (bord d'en face) : deux demi-courbes
   * qui se creusent de `depth` dans la direction `n` au milieu de la gouttière.
   */
  function neckCurve(from, to, n, depth) {
    const half = [(to[0] - from[0]) / 2, (to[1] - from[1]) / 2];
    const M = [from[0] + half[0] + n[0] * depth, from[1] + half[1] + n[1] * depth];
    return 'C' + [
      [from[0] + n[0] * depth * K, from[1] + n[1] * depth * K], [M[0] - half[0] * K, M[1] - half[1] * K], M,
    ].map(pt).join(' ') + ' C' + [
      [M[0] + half[0] * K, M[1] + half[1] * K], [to[0] + n[0] * depth * K, to[1] + n[1] * depth * K], to,
    ].map(pt).join(' ');
  }

  // ── Col ─────────────────────────────────────────────────────────────────

  /** Col centré sur l'intervalle [lo, hi] commun : { s, e, c } ou null s'il ne tient pas hors des coins. */
  function neckOn(lo, hi, R) {
    const room = (hi - lo) / 2 - R;
    const inner = Math.min(NECK_MAX, Math.max(NECK_MIN, (hi - lo) * NECK_RATIO));
    const half = Math.min(inner / 2 + NECK_PINCH, room);
    if (half < NECK_PINCH + NECK_MIN / 4) return null;
    const c = (lo + hi) / 2;
    return { s: c - half, e: c + half, c };
  }

  /** Contour horaire d'une case, de son coin haut-gauche, sans le fermer. */
  function boxRun(r, R) {
    return [
      `L${pt([right(r) - R, r.y])}`, arc(R, [right(r), r.y + R]),
      `L${pt([right(r), bottom(r) - R])}`, arc(R, [right(r) - R, bottom(r)]),
      `L${pt([r.x + R, bottom(r)])}`, arc(R, [r.x, bottom(r) - R]),
      `L${pt([r.x, r.y + R])}`, arc(R, [r.x + R, r.y]),
    ];
  }

  /**
   * Contour d'une seule pièce pour deux cases voisines (l'une au-dessus de
   * l'autre, ou côte à côte) reliées par un col. null si elles ne se touchent
   * pas ou si le bord commun est trop court.
   */
  function neckPath(a, b, R, gap) {
    const near = (d) => Math.abs(d - gap) <= TOLERANCE;
    const stacked = near(b.y - bottom(a));
    if (!stacked && !near(b.x - right(a))) return null;
    const neck = stacked
      ? neckOn(Math.max(a.x, b.x), Math.min(right(a), right(b)), R)
      : neckOn(Math.max(a.y, b.y), Math.min(bottom(a), bottom(b)), R);
    if (!neck) return null;
    if (stacked) {
      // Bord bas de a parcouru vers la gauche : on descend au point e, on fait
      // le tour de b à partir de là, et on remonte au point s.
      return [
        `M${pt([a.x + R, a.y])}`, `L${pt([right(a) - R, a.y])}`, arc(R, [right(a), a.y + R]),
        `L${pt([right(a), bottom(a) - R])}`, arc(R, [right(a) - R, bottom(a)]),
        `L${pt([neck.e, bottom(a)])}`, neckCurve([neck.e, bottom(a)], [neck.e, b.y], [-1, 0], NECK_PINCH),
        `L${pt([right(b) - R, b.y])}`, arc(R, [right(b), b.y + R]),
        `L${pt([right(b), bottom(b) - R])}`, arc(R, [right(b) - R, bottom(b)]),
        `L${pt([b.x + R, bottom(b)])}`, arc(R, [b.x, bottom(b) - R]),
        `L${pt([b.x, b.y + R])}`, arc(R, [b.x + R, b.y]),
        `L${pt([neck.s, b.y])}`, neckCurve([neck.s, b.y], [neck.s, bottom(a)], [1, 0], NECK_PINCH),
        `L${pt([a.x + R, bottom(a)])}`, arc(R, [a.x, bottom(a) - R]),
        `L${pt([a.x, a.y + R])}`, arc(R, [a.x + R, a.y]), 'Z',
      ].join(' ');
    }
    // Côte à côte : bord droit de a parcouru vers le bas, on passe à s, on
    // fait le tour de b depuis son bord gauche, et on revient à e.
    return [
      `M${pt([a.x + R, a.y])}`, `L${pt([right(a) - R, a.y])}`, arc(R, [right(a), a.y + R]),
      `L${pt([right(a), neck.s])}`, neckCurve([right(a), neck.s], [b.x, neck.s], [0, 1], NECK_PINCH),
      `L${pt([b.x, b.y + R])}`, arc(R, [b.x + R, b.y]),
    ].concat(boxRun(b, R).slice(0, 6), [
      `L${pt([b.x, neck.e])}`, neckCurve([b.x, neck.e], [right(a), neck.e], [0, -1], NECK_PINCH),
      `L${pt([right(a), bottom(a) - R])}`, arc(R, [right(a) - R, bottom(a)]),
      `L${pt([a.x + R, bottom(a)])}`, arc(R, [a.x, bottom(a) - R]),
      `L${pt([a.x, a.y + R])}`, arc(R, [a.x + R, a.y]), 'Z',
    ]).join(' ');
  }

  // ── Épaulement ──────────────────────────────────────────────────────────

  /**
   * Contour d'une seule pièce pour `top` posée sur `base`, bords droits
   * alignés (sens horaire). Si `base` déborde à gauche, toute la largeur de
   * `top` fusionne et l'angle rentrant prend un congé creux ; si les deux
   * cases ont la même largeur, seule la partie droite fusionne et la
   * gouttière restante se ferme en U. null si la disposition ne s'y prête pas.
   */
  function shoulderPath(top, base, R, gap) {
    const x2 = right(top);
    const g = base.y - bottom(top);
    if (Math.abs(right(base) - x2) > TOLERANCE || Math.abs(g - gap) > TOLERANCE || top.x < base.x - TOLERANCE) return null;
    if (top.h < 2 * R + FILLET || base.h < 2 * R) return null;
    const outer = [
      `M${pt([top.x + R, top.y])}`, `L${pt([x2 - R, top.y])}`, arc(R, [x2, top.y + R]),
      `L${pt([x2, bottom(base) - R])}`, arc(R, [x2 - R, bottom(base)]),
      `L${pt([base.x + R, bottom(base)])}`, arc(R, [base.x, bottom(base) - R]),
      `L${pt([base.x, base.y + R])}`, arc(R, [base.x + R, base.y]),
    ];
    const close = [`L${pt([top.x, top.y + R])}`, arc(R, [top.x + R, top.y]), 'Z'];
    if (top.x - base.x >= R + FILLET) {
      // Congé creux : du bord haut de la base au flanc gauche de la case du dessus.
      return outer.concat(`L${pt([top.x - FILLET, base.y])}`, arc(FILLET, [top.x, base.y - FILLET], 0), close).join(' ');
    }
    const fuse = Math.min(FUSE_MAX, Math.max(FUSE_MIN, top.w * FUSE_RATIO));
    const t0 = x2 - R - fuse;
    if (t0 - SHOULDER_PINCH < top.x + R) return null;
    return outer.concat(
      `L${pt([t0, base.y])}`, neckCurve([t0, base.y], [t0, bottom(top)], [1, 0], SHOULDER_PINCH),
      `L${pt([top.x + R, bottom(top)])}`, arc(R, [top.x, bottom(top) - R]), close,
    ).join(' ');
  }

  // ── Montage dans la page ────────────────────────────────────────────────

  /** Paires reliées : clés data-link et tracé. */
  const PAIRS = [
    { keys: ['count', 'gens'], path: neckPath },
    { keys: ['makers', 'decades'], path: shoulderPath },
  ];

  /** Boîte d'une case relative à la grille, rentrée d'un demi-pixel (filet net). */
  function boxOf(node, origin) {
    const b = node.getBoundingClientRect();
    return { x: b.left - origin.left + 0.5, y: b.top - origin.top + 0.5, w: b.width - 1, h: b.height - 1 };
  }

  function draw(grid, svg, tiles) {
    const origin = grid.getBoundingClientRect();
    const style = root.getComputedStyle(grid);
    const gap = (parseFloat(style.columnGap) || parseFloat(style.rowGap) || 0) + 1;
    const radius = Math.max(0, (parseFloat(root.getComputedStyle(Object.values(tiles)[0]).borderTopLeftRadius) || 0) - 0.5);
    const parts = [];
    PAIRS.forEach(({ keys, path }) => {
      const [a, b] = keys.map((k) => tiles[k]);
      const d = a && b ? path(boxOf(a, origin), boxOf(b, origin), radius, gap) : null;
      if (d) parts.push(d);
      [a, b].forEach((tile) => { if (tile) tile.classList.toggle('is-fused', Boolean(d)); });
    });
    svg.setAttribute('viewBox', `0 0 ${round(origin.width)} ${round(origin.height)}`);
    const shape = svg.querySelector('path');
    if (parts.length) shape.setAttribute('d', parts.join(' ')); else shape.removeAttribute('d');
  }

  /** Installe la silhouette derrière la grille et la redessine à chaque changement de taille. */
  function mount(grid) {
    if (!grid || grid.querySelector('.lp-links')) return;
    const tiles = {};
    grid.querySelectorAll(':scope > [data-link]').forEach((tile) => { tiles[tile.dataset.link] = tile; });
    if (Object.keys(tiles).length < 2) return;
    const svg = root.document.createElementNS(SVG_NS, 'svg');
    svg.setAttribute('class', 'lp-links');
    svg.setAttribute('aria-hidden', 'true');
    svg.setAttribute('focusable', 'false');
    const shape = root.document.createElementNS(SVG_NS, 'path');
    shape.setAttribute('class', 'lp-links__shape');
    svg.append(shape);
    grid.prepend(svg);
    let queued = false;
    const redraw = () => {
      if (queued) return;
      queued = true;
      root.requestAnimationFrame(() => { queued = false; draw(grid, svg, tiles); });
    };
    draw(grid, svg, tiles);
    if (!('ResizeObserver' in root)) return;
    const ro = new root.ResizeObserver(redraw);
    [grid, ...Object.values(tiles)].forEach((node) => ro.observe(node));
  }

  root.VH.home.links = { mount, neckOn, neckPath, shoulderPath };

  if (typeof module !== 'undefined' && module.exports) module.exports = root.VH.home.links;
})();
