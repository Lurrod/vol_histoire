/* Frise — déplacement dans la piste horizontale.
 *
 * La piste défile nativement (barre, pavé tactile, doigt). En plus :
 *  - la molette verticale la fait avancer, avec un glissé amorti ; arrivée à
 *    un bout, la molette rend la main à la page (couverture, pied de page) ;
 *  - à la souris, on la saisit et on la fait glisser ;
 *  - l'année et la décennie sous le repère (40 % de la largeur) sont
 *    reportées sur la mini-carte.
 * En frise verticale (téléphone, tablette en portrait, écran très bas :
 * timeline-responsive.css), la feuille de style la remet debout : la page
 * défile normalement et seul le suivi de l'année reste actif. */
(function () {
  window.VH = window.VH || {};
  window.VH.timeline = window.VH.timeline || {};

  // Repère de lecture : part de la largeur (ou de la hauteur) visible.
  const ANCHOR_RATIO = 0.4;
  // Amorti du glissé à la molette : part de l'écart parcourue à chaque image.
  const WHEEL_EASE = 0.22;
  // Lignes et pages de molette converties en pixels (deltaMode 1 et 2).
  const LINE_PX = 32;
  // Seuil (px) au-delà duquel un appui souris devient un glisser.
  const DRAG_THRESHOLD = 6;
  // Marge laissée à gauche quand on saute à une décennie ou une année (px).
  const JUMP_MARGIN = 24;

  let years = [];
  let chapters = [];
  let total = 0;
  let target = null;
  let frame = 0;
  let drag = null;
  let bound = false;
  let onChange = () => {};

  function util() { return VH.timeline.util; }
  function scroller() { return document.getElementById('tl-scroller'); }
  function track() { return document.getElementById('tl-chapters'); }
  function clamp(v, min, max) { return Math.max(min, Math.min(max, v)); }

  /* Vrai quand la piste défile à l'horizontale (sinon : frise verticale). */
  function isHorizontal() {
    const s = scroller();
    if (!s || typeof window.getComputedStyle !== 'function') return false;
    const overflow = window.getComputedStyle(s).overflowX;
    return (overflow === 'auto' || overflow === 'scroll') && s.scrollWidth > s.clientWidth;
  }

  function maxScroll() {
    const s = scroller();
    return s ? Math.max(0, s.scrollWidth - s.clientWidth) : 0;
  }

  /* ========================================================================
     POSITIONS
     ======================================================================== */

  /* Positions des colonnes d'année et des décennies, relatives à la piste. */
  function measure() {
    const t = track();
    if (!t) return { years: [], chapters: [], total: 0 };
    const origin = t.getBoundingClientRect().left;
    const box = el => { const r = el.getBoundingClientRect(); return { left: r.left - origin, right: r.right - origin }; };
    chapters = Array.from(t.querySelectorAll('.tl-chapter')).map(ch => ({ decade: Number(ch.dataset.decade), ...box(ch) }));
    years = Array.from(t.querySelectorAll('.tl-year')).map(li => ({
      year: Number(li.dataset.year),
      decade: Number(li.closest('.tl-chapter').dataset.decade),
      ...box(li),
    }));
    total = t.scrollWidth || (chapters.length ? chapters[chapters.length - 1].right : 0);
    return { years, chapters, total };
  }

  /* Année et décennie au point `x` de la piste. Dans le panneau d'une
   * décennie : sa première année. */
  function locate(x, ys = years, chs = chapters) {
    if (ys.length === 0) return null;
    const ch = chs.find(c => x >= c.left && x < c.right) || (x < (chs[0] || {}).left ? chs[0] : chs[chs.length - 1]);
    const inDecade = ys.filter(y => y.decade === ch.decade);
    if (inDecade.length === 0) return { year: ys[0].year, decade: ys[0].decade };
    let hit = inDecade[0];
    inDecade.forEach(y => { if (y.left <= x) hit = y; });
    return { year: hit.year, decade: ch.decade };
  }

  /* Repère en frise verticale : colonne d'année qui croise 35 % de la hauteur. */
  function locateVertical() {
    const anchor = window.innerHeight * 0.35;
    let hit = null;
    let first = null;
    document.querySelectorAll('#tl-chapters .tl-year').forEach(li => {
      const r = li.getBoundingClientRect();
      // Les années vides sont masquées en frise verticale : aucune boîte.
      if (r.height === 0) return;
      if (!first) first = li;
      if (r.top <= anchor) hit = li;
    });
    hit = hit || first;
    if (!hit) return null;
    return { year: Number(hit.dataset.year), decade: Number(hit.closest('.tl-chapter').dataset.decade) };
  }

  /* Reporte la position courante (mini-carte, année, décennie). */
  function update() {
    const s = scroller();
    if (!s) return;
    if (isHorizontal()) {
      const here = locate(s.scrollLeft + s.clientWidth * ANCHOR_RATIO);
      onChange({ here, start: total ? s.scrollLeft / total : 0, size: total ? s.clientWidth / total : 1 });
    } else {
      onChange({ here: locateVertical(), start: 0, size: 1 });
    }
  }

  /* ========================================================================
     SAUTS
     ======================================================================== */

  function stopGlide() {
    if (frame) cancelAnimationFrame(frame);
    frame = 0;
    target = null;
  }

  function scrollToX(x, smooth = true) {
    const s = scroller();
    if (!s) return;
    stopGlide();
    const left = clamp(Math.round(x), 0, maxScroll());
    const behavior = smooth ? util().scrollBehavior() : 'auto';
    if (typeof s.scrollTo === 'function') s.scrollTo({ left, behavior });
    else s.scrollLeft = left;
  }

  function goToDecade(decade, smooth = true) {
    const el = document.getElementById('ch-' + decade);
    if (!el) return false;
    if (!isHorizontal()) { util().scrollToElement(el); return true; }
    measure();
    const ch = chapters.find(c => c.decade === Number(decade));
    if (ch) scrollToX(ch.left - JUMP_MARGIN, smooth);
    return true;
  }

  /* Place l'année sous le repère de lecture. */
  function goToYear(year, smooth = true) {
    const el = document.getElementById('y-' + year);
    if (!el) return false;
    if (!isHorizontal()) { util().scrollToElement(el); return true; }
    measure();
    const y = years.find(item => item.year === Number(year));
    const s = scroller();
    if (y && s) scrollToX(y.left - s.clientWidth * ANCHOR_RATIO + JUMP_MARGIN, smooth);
    return true;
  }

  /* Part `f` (0 → 1) de la piste amenée au centre de la vue (mini-carte). */
  function goToFraction(f, smooth = true) {
    const s = scroller();
    if (!s || !total) return;
    scrollToX(f * total - s.clientWidth / 2, smooth);
  }

  /* Année ou décennie voisine de la position courante (sens -1 ou +1).
   * Renvoie faux quand il n'y a plus rien dans ce sens. */
  function step(dir, unit) {
    const s = scroller();
    const here = isHorizontal() && s ? locate(s.scrollLeft + s.clientWidth * ANCHOR_RATIO) : locateVertical();
    if (!here) return false;
    if (unit === 'year') {
      const idx = years.findIndex(y => y.year === here.year);
      const next = years[idx + dir];
      return next ? goToYear(next.year) : false;
    }
    const decades = chapters.length ? chapters.map(c => c.decade)
      : Array.from(document.querySelectorAll('#tl-chapters .tl-chapter')).map(c => Number(c.dataset.decade));
    const next = decades[decades.indexOf(here.decade) + dir];
    return next !== undefined ? goToDecade(next) : false;
  }

  function atEdge(dir) {
    const s = scroller();
    if (!s || !isHorizontal()) return true;
    return dir > 0 ? s.scrollLeft >= maxScroll() - 1 : s.scrollLeft <= 0;
  }

  /* ========================================================================
     MOLETTE ET GLISSER
     ======================================================================== */

  function glide() {
    const s = scroller();
    if (!s || target === null) { frame = 0; return; }
    const diff = target - s.scrollLeft;
    if (Math.abs(diff) < 1) {
      s.scrollLeft = target;
      stopGlide();
      return;
    }
    s.scrollLeft += Math.sign(diff) * Math.max(1, Math.abs(diff) * WHEEL_EASE);
    frame = requestAnimationFrame(glide);
  }

  /* Molette verticale → défilement horizontal. Les gestes déjà horizontaux
   * (pavé tactile, Maj + molette) et le zoom (Ctrl) restent natifs. */
  function onWheel(e) {
    if (e.ctrlKey || e.shiftKey || !isHorizontal()) return;
    if (Math.abs(e.deltaX) >= Math.abs(e.deltaY) || e.deltaY === 0) return;
    const s = scroller();
    let delta = e.deltaY;
    if (e.deltaMode === 1) delta *= LINE_PX;
    else if (e.deltaMode === 2) delta *= s.clientWidth;
    const base = target === null ? s.scrollLeft : target;
    // Au bout de la piste, la page reprend la main.
    if ((delta < 0 && base <= 0) || (delta > 0 && base >= maxScroll() - 1)) return;
    e.preventDefault();
    target = clamp(base + delta, 0, maxScroll());
    if (util().prefersReducedMotion()) {
      s.scrollLeft = target;
      target = null;
      return;
    }
    if (!frame) frame = requestAnimationFrame(glide);
  }

  function swallowClick(e) {
    e.preventDefault();
    e.stopPropagation();
  }

  function onPointerDown(e) {
    if (e.pointerType !== 'mouse' || e.button !== 0 || !isHorizontal()) return;
    if (e.target.closest && e.target.closest('input, select, textarea, [contenteditable]')) return;
    stopGlide();
    drag = { x: e.clientX, left: scroller().scrollLeft, id: e.pointerId, moved: false };
  }

  function onPointerMove(e) {
    if (!drag || e.pointerId !== drag.id) return;
    const s = scroller();
    const dx = e.clientX - drag.x;
    if (!drag.moved) {
      if (Math.abs(dx) < DRAG_THRESHOLD) return;
      drag.moved = true;
      try { s.setPointerCapture(drag.id); } catch { /* pointeur déjà relâché */ }
      s.classList.add('is-dragging');
      const sel = window.getSelection && window.getSelection();
      if (sel && sel.removeAllRanges) sel.removeAllRanges();
    }
    s.scrollLeft = drag.left - dx;
  }

  function onPointerUp(e) {
    if (!drag || e.pointerId !== drag.id) return;
    const s = scroller();
    if (drag.moved) {
      s.classList.remove('is-dragging');
      // Le clic qui suit un glisser ne doit pas ouvrir de lien ni de tiroir.
      s.addEventListener('click', swallowClick, { capture: true, once: true });
      setTimeout(() => s.removeEventListener('click', swallowClick, { capture: true }), 0);
    }
    drag = null;
  }

  /* ========================================================================
     INITIALISATION
     ======================================================================== */

  /**
   * @param {(state: { here: {year, decade}|null, start: number, size: number }) => void} listener
   */
  function init(listener) {
    if (typeof listener === 'function') onChange = listener;
    const s = scroller();
    if (!s || bound) return;
    bound = true;
    let ticking = false;
    const onScroll = () => {
      if (ticking) return;
      ticking = true;
      requestAnimationFrame(() => { update(); ticking = false; });
    };
    s.addEventListener('scroll', onScroll, { passive: true });
    window.addEventListener('scroll', onScroll, { passive: true });
    s.addEventListener('wheel', onWheel, { passive: false });
    s.addEventListener('pointerdown', onPointerDown);
    s.addEventListener('pointermove', onPointerMove);
    s.addEventListener('pointerup', onPointerUp);
    s.addEventListener('pointercancel', onPointerUp);
    // Les images et les liens se « traînent » nativement : on garde le glisser.
    s.addEventListener('dragstart', e => e.preventDefault());
  }

  function _reset() {
    stopGlide();
    years = []; chapters = []; total = 0; drag = null; bound = false;
    onChange = () => {};
  }

  const api = {
    ANCHOR_RATIO,
    isHorizontal,
    measure,
    locate,
    locateVertical,
    update,
    scrollToX,
    goToDecade,
    goToYear,
    goToFraction,
    step,
    atEdge,
    onWheel,
    init,
    _reset,
  };
  window.VH.timeline.frise = api;

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = api;
  }
})();
