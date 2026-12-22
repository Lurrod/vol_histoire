/* VH.home.frise — les conflits sur une frise de 1945 à aujourd'hui.
 *
 * Une barre par conflit (lien vers sa page), de la longueur de sa durée,
 * rangée dans le premier couloir libre pour qu'aucune ne se chevauche. Un
 * conflit en cours court jusqu'à l'an prochain, bord droit en fondu. Le nom
 * est écrit dans la barre quand il y tient, sinon il n'apparaît que dans la
 * bulle (survol ou focus clavier). Sans date de début, un conflit ne peut pas
 * être placé : il reste sur la page des conflits. */
(function () {
  'use strict';

  const root = typeof window !== 'undefined' ? window : globalThis;
  root.VH = root.VH || {};
  root.VH.home = root.VH.home || {};

  const FROM = 1945;

  function data() { return root.VH.home.data; }
  function lastYear() { return new Date().getFullYear() + 1; }

  /** Couloirs : [{ war, lane }] ; un an d'écart minimum dans un couloir, et
   *  trois ans entre deux débuts : une barre courte garde 24 px de large. */
  function lanes(wars, to) {
    const sorted = wars
      .filter((w) => Number.isFinite(w.start_year))
      .sort((a, b) => a.start_year - b.start_year || (b.end_year || to) - (a.end_year || to));
    const ends = [];
    return sorted.map((war) => {
      let lane = ends.findIndex((end) => end <= war.start_year);
      if (lane === -1) { lane = ends.length; ends.push(0); }
      ends[lane] = Math.max((war.end_year || to) + 2, war.start_year + 3);
      return { war, lane };
    });
  }

  function pct(year, to) { return ((year - FROM) / (to - FROM)) * 100; }

  function renderAxis(axis, to) {
    const items = [];
    for (let y = 1950; y < to; y += 10) {
      const tick = data().el('li', '', String(y));
      tick.style.setProperty('--x', pct(y, to) + '%');
      items.push(tick);
    }
    axis.replaceChildren(...items);
  }

  function bar(war, lane, to) {
    const { el, years, aircraftCount } = data();
    const link = el('a', 'lp-frise__bar' + (war.end_year ? '' : ' is-open'));
    const meta = years(war) + ' · ' + aircraftCount(war.count);
    link.href = '/conflits/' + war.slug;
    link.setAttribute('aria-label', war.name + ', ' + meta);
    link.dataset.name = war.name;
    link.dataset.meta = meta;
    link.style.setProperty('--x', pct(war.start_year, to) + '%');
    link.style.setProperty('--w', (pct(war.end_year ? war.end_year + 1 : to, to) - pct(war.start_year, to)) + '%');
    link.style.setProperty('--lane', String(lane));
    link.append(el('span', 'lp-frise__label', war.name));
    return link;
  }

  function fitLabels(list) {
    list.querySelectorAll('.lp-frise__bar').forEach((link) => {
      const label = link.firstChild;
      link.classList.toggle('is-tight', label.scrollWidth > link.clientWidth - 12);
    });
  }

  function bindTip(chart, list, tip) {
    function show(link) {
      tip.replaceChildren(data().el('strong', '', link.dataset.name), data().el('span', '', link.dataset.meta));
      tip.hidden = false;
      const box = chart.getBoundingClientRect();
      const r = link.getBoundingClientRect();
      const x = Math.min(Math.max(r.left - box.left + r.width / 2, 110), box.width - 110);
      tip.style.setProperty('--tx', x + 'px');
      tip.style.setProperty('--ty', (r.top - box.top) + 'px');
    }
    const hide = () => { tip.hidden = true; };
    const pick = (e) => e.target.closest && e.target.closest('.lp-frise__bar');
    list.addEventListener('pointerover', (e) => { const l = pick(e); if (l) show(l); });
    list.addEventListener('pointerleave', hide);
    list.addEventListener('focusin', (e) => { const l = pick(e); if (l) show(l); });
    list.addEventListener('focusout', hide);
  }

  /** @param {Array<object>} wars  /api/home → wars */
  function render(wars) {
    const chart = root.document.getElementById('lp-frise');
    if (!chart) return;
    const placed = lanes(Array.isArray(wars) ? wars : [], lastYear());
    if (!placed.length) {
      chart.closest('section').hidden = true;
      return;
    }
    const to = lastYear();
    const list = chart.querySelector('.lp-frise__lanes');
    renderAxis(chart.querySelector('.lp-frise__axis'), to);
    chart.style.setProperty('--lanes', String(1 + Math.max(...placed.map((p) => p.lane))));
    list.replaceChildren(...placed.map((p) => {
      const li = data().el('li');
      li.append(bar(p.war, p.lane, to));
      return li;
    }));
    fitLabels(list);
    if ('ResizeObserver' in root) new root.ResizeObserver(() => fitLabels(list)).observe(chart);
    bindTip(chart, list, chart.querySelector('.lp-frise__tip'));
  }

  root.VH.home.frise = { render, lanes, pct };

  if (typeof module !== 'undefined' && module.exports) module.exports = root.VH.home.frise;
})();
