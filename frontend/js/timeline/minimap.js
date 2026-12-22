/* Frise — mini-carte sous la piste : la frise entière en réduction.
 *
 *  - l'année sous le repère de lecture (odomètre) et le libellé de l'époque ;
 *  - un trait par année, de la hauteur de son nombre d'appareils, placé à la
 *    position réelle de sa colonne (les colonnes n'ont pas toutes la même
 *    largeur) ;
 *  - la fenêtre de ce qui est à l'écran ;
 *  - un bouton par décennie (le chemin au clavier).
 * Un clic ou un glisser sur la carte amène l'endroit visé au centre de la vue.
 * En frise verticale (timeline-responsive.css), il ne reste que les boutons de décennie, collés
 * sous l'en-tête. */
(function () {
  window.VH = window.VH || {};
  window.VH.timeline = window.VH.timeline || {};

  let lastYear = null;
  let lastDecade = null;
  let pointer = null;

  function util() { return VH.timeline.util; }
  function frise() { return VH.timeline.frise; }

  /* Année affichée pour une décennie : 1945 pour la décennie « 1940 ». */
  function tickYear(decade) {
    return Math.max(decade, util().START_YEAR);
  }

  function renderDecades(decades) {
    const ol = util().el('ol', 'tl-map-decades');
    ol.append(...decades.map(d => {
      const btn = util().el('button', 'tl-map-decade', tickYear(d.decade));
      btn.type = 'button';
      btn.dataset.decade = String(d.decade);
      // Le nom commence par le texte affiché : à la voix, « 1945 » suffit (WCAG 2.5.3).
      btn.setAttribute('aria-label', util().t('timeline.ruler_jump', `${tickYear(d.decade)}, aller aux années ${d.decade}`, { year: String(tickYear(d.decade)), decade: String(d.decade) }));
      const li = util().el('li');
      li.append(btn);
      return li;
    }));
    return ol;
  }

  /* Construit la mini-carte (structure seulement : les positions viennent de
   * place(), une fois la piste mise en page). */
  function render(decades) {
    const root = document.getElementById('tl-map');
    if (!root) return;
    const bars = util().el('div', 'tl-map-bars');
    bars.setAttribute('aria-hidden', 'true');
    const win = util().el('span', 'tl-map-window');
    win.setAttribute('aria-hidden', 'true');
    root.replaceChildren(bars, win, renderDecades(decades));
    bind(root);
    const year = lastYear;
    const decade = lastDecade;
    lastYear = null;
    if (year !== null) setYear(year, decade);
  }

  /**
   * Positions mesurées par frise.measure().
   * @param {{ years: object[], chapters: object[], total: number }} layout
   */
  function place(layout) {
    const root = document.getElementById('tl-map');
    if (!root || !layout || !layout.total) return;
    const pct = x => `${((x / layout.total) * 100).toFixed(3)}%`;
    const counts = new Map(Array.from(document.querySelectorAll('#tl-chapters .tl-year'))
      .map(li => [Number(li.dataset.year), Number(li.dataset.count) || 0]));
    const max = Math.max(1, ...counts.values());
    const bars = root.querySelector('.tl-map-bars');
    if (bars) {
      bars.replaceChildren(...layout.years.map(() => {
        const bar = document.createElement('span');
        bar.className = 'tl-map-bar';
        return bar;
      }));
      Array.from(bars.children).forEach((bar, i) => {
        const y = layout.years[i];
        bar.style.setProperty('--x', pct((y.left + y.right) / 2));
        bar.style.setProperty('--h', ((counts.get(y.year) || 0) / max).toFixed(3));
        bar.classList.toggle('is-empty', !counts.get(y.year));
      });
    }
    root.querySelectorAll('.tl-map-decade').forEach(btn => {
      const ch = layout.chapters.find(c => c.decade === Number(btn.dataset.decade));
      if (ch) btn.parentElement.style.setProperty('--x', pct(ch.left));
    });
  }

  /* Fenêtre de la vue : `start` et `size` en parts de la piste (0 → 1). */
  function setWindow(start, size) {
    const win = document.querySelector('#tl-map .tl-map-window');
    if (!win) return;
    win.style.setProperty('--x', `${(Math.max(0, start) * 100).toFixed(3)}%`);
    win.style.setProperty('--w', `${(Math.min(1, size) * 100).toFixed(3)}%`);
  }

  /* Reporte l'année courante : odomètre, époque, décennie active. */
  function setYear(year, decade) {
    if (year === lastYear && decade === lastDecade) return;
    const decadeChanged = decade !== lastDecade;
    lastYear = year;
    lastDecade = decade;
    const num = document.getElementById('tl-bar-year');
    if (num) {
      if (window.VH.rollingNumber) VH.rollingNumber.setText(num, String(year));
      else num.textContent = String(year);
    }
    if (decadeChanged) {
      const era = document.getElementById('tl-bar-era');
      if (era) era.textContent = decade !== null && decade !== undefined ? VH.timeline.era.getEra(decade).label : '';
    }
    document.querySelectorAll('.tl-map-decade').forEach(btn => {
      const active = Number(btn.dataset.decade) === decade;
      btn.classList.toggle('active', active);
      if (active) btn.setAttribute('aria-current', 'true');
      else btn.removeAttribute('aria-current');
      if (active && decadeChanged) revealDecade(btn);
    });
  }

  /* Frise verticale : la barre des décennies défile d'elle-même pour garder
   * la décennie active en vue. */
  function revealDecade(btn) {
    const map = document.getElementById('tl-map');
    const item = btn.parentElement;
    if (!map || !item || map.scrollWidth <= map.clientWidth) return;
    map.scrollLeft = item.offsetLeft - (map.clientWidth - item.offsetWidth) / 2;
  }

  /* ========================================================================
     POINTEUR
     ======================================================================== */

  function fractionAt(root, clientX) {
    const r = root.getBoundingClientRect();
    return r.width > 0 ? Math.max(0, Math.min(1, (clientX - r.left) / r.width)) : 0;
  }

  function bind(root) {
    if (root.dataset.bound) return;
    root.dataset.bound = '1';
    root.addEventListener('click', e => {
      const btn = e.target.closest && e.target.closest('.tl-map-decade');
      if (btn) frise().goToDecade(Number(btn.dataset.decade));
    });
    // Glisser sur la carte (hors boutons) : la vue suit le pointeur.
    root.addEventListener('pointerdown', e => {
      if (e.button !== 0 || (e.target.closest && e.target.closest('.tl-map-decade'))) return;
      if (!frise().isHorizontal()) return;
      pointer = e.pointerId;
      try { root.setPointerCapture(pointer); } catch { /* ignore */ }
      root.classList.add('is-scrubbing');
      frise().goToFraction(fractionAt(root, e.clientX), true);
    });
    root.addEventListener('pointermove', e => {
      if (pointer !== e.pointerId) return;
      frise().goToFraction(fractionAt(root, e.clientX), false);
    });
    const end = e => {
      if (pointer !== e.pointerId) return;
      pointer = null;
      root.classList.remove('is-scrubbing');
    };
    root.addEventListener('pointerup', end);
    root.addEventListener('pointercancel', end);
  }

  /* Bas réel de l'en-tête (il se resserre au défilement et, sous 64em, flotte
   * à quelques pixels du haut) : la barre des décennies de la frise verticale
   * se colle juste dessous. Menu ouvert, on garde la valeur précédente. */
  function syncBarTop() {
    const bar = document.getElementById('tl-ruler');
    const header = document.querySelector('body > header');
    if (!bar || !header) return;
    const apply = () => {
      if (header.classList.contains('menu-open')) return;
      bar.style.setProperty('--tl-bar-top', header.getBoundingClientRect().bottom + 'px');
    };
    apply();
    if (typeof ResizeObserver === 'function') new ResizeObserver(apply).observe(header, { box: 'border-box' });
  }

  /* Lien direct : /timeline#1962 amène l'année, #ch-1960 la décennie. */
  function parseHash(hash) {
    const m = /^#(ch-|y-)?(\d{4})$/.exec(hash || '');
    if (!m) return null;
    const n = Number(m[2]);
    return m[1] === 'ch-' ? { decade: Math.floor(n / 10) * 10 } : { year: n, decade: Math.floor(n / 10) * 10 };
  }

  function jumpToHash(hash) {
    const target = parseHash(hash);
    if (!target) return false;
    if (target.year && frise().goToYear(target.year, false)) return true;
    return frise().goToDecade(target.decade, false);
  }

  function _reset() { lastYear = null; lastDecade = null; pointer = null; }

  const api = { tickYear, render, place, setWindow, setYear, syncBarTop, parseHash, jumpToHash, _reset };
  window.VH.timeline.minimap = api;

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = api;
  }
})();
