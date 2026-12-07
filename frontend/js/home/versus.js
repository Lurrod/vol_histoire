/* VH.home.versus — « Comparez deux avions ».
 *
 * Deux <select> natifs (améliorés par VH.customSelect, comme partout sur le
 * site) alimentés par /api/home → compare. Chaque mesure est une ligne de deux
 * barres face à face ; la plus grande valeur passe en or. Les barres sont
 * rapportées au maximum de toute la sélection, pour rester comparables d'une
 * paire à l'autre. Le bouton ouvre la vraie comparaison du hangar. */
(function () {
  'use strict';

  const root = typeof window !== 'undefined' ? window : globalThis;
  root.VH = root.VH || {};
  root.VH.home = root.VH.home || {};

  const DEFAULTS = ['Rafale', 'F-15 Eagle'];

  function data() { return root.VH.home.data; }

  const FORMATS = {
    mach: (v) => 'Mach ' + data().fmt(v, 2),
    combat_radius: (v) => data().fmt(v) + ' km',
    thrust_total: (v) => data().fmt(v, 1) + ' kN',
    mtow_t: (v) => data().fmt(v, 1) + ' t',
    ceiling: (v) => data().fmt(v) + ' m',
    units_built: (v) => data().fmt(v),
  };

  function maxima(aircraft) {
    const max = {};
    aircraft.forEach((a) => {
      Object.keys(FORMATS).forEach((k) => {
        if (Number.isFinite(a[k])) max[k] = Math.max(max[k] || 0, a[k]);
      });
    });
    return max;
  }

  function fillSelect(select, aircraft, selectedId) {
    const { el } = data();
    select.replaceChildren(...aircraft.map((a) => {
      const opt = el('option', '', a.name);
      opt.value = String(a.id);
      opt.selected = a.id === selectedId;
      return opt;
    }));
  }

  function paintSide(row, side, value, best, max) {
    const key = row.dataset.metric;
    const label = row.querySelector('.lp-vs__val--' + side);
    const bar = row.querySelector('.lp-vs__track--' + side + ' .lp-vs__bar');
    const known = Number.isFinite(value);
    label.textContent = known ? FORMATS[key](value) : data().t('home.lp.compare_na');
    bar.style.setProperty('--v', String(known && max[key] ? value / max[key] : 0));
    bar.classList.toggle('is-best', best);
  }

  function paintLink(link, plane) {
    link.href = plane.path;
    link.textContent = data().t('home.lp.compare_sheet', { name: plane.name });
  }

  function update(ctx) {
    const a = ctx.byId[ctx.selA.value];
    const b = ctx.byId[ctx.selB.value];
    if (!a || !b) return;
    ctx.rows.forEach((row) => {
      const va = a[row.dataset.metric];
      const vb = b[row.dataset.metric];
      const hasA = Number.isFinite(va);
      const hasB = Number.isFinite(vb);
      paintSide(row, 'a', va, hasA && (!hasB || va > vb), ctx.max);
      paintSide(row, 'b', vb, hasB && (!hasA || vb > va), ctx.max);
    });
    paintLink(ctx.linkA, a);
    paintLink(ctx.linkB, b);
    ctx.hangar.href = '/hangar?compare=' + a.id + ',' + b.id;
  }

  function pickDefaults(aircraft) {
    const found = DEFAULTS.map((name) => aircraft.find((a) => a.name === name));
    const first = found[0] || aircraft[0];
    const second = found[1] && found[1] !== first ? found[1] : aircraft.find((a) => a !== first);
    return [first, second];
  }

  /** @param {Array<object>} aircraft  /api/home → compare */
  function init(aircraft) {
    const doc = root.document;
    const section = doc.querySelector('.lp-compare');
    const list = Array.isArray(aircraft) ? aircraft : [];
    if (list.length < 2) {
      if (section) section.hidden = true;
      return null;
    }
    const [first, second] = pickDefaults(list);
    const ctx = {
      selA: doc.getElementById('lp-vs-a'),
      selB: doc.getElementById('lp-vs-b'),
      rows: Array.from(doc.querySelectorAll('.lp-vs__row')),
      linkA: doc.getElementById('lp-vs-link-a'),
      linkB: doc.getElementById('lp-vs-link-b'),
      hangar: doc.getElementById('lp-vs-hangar'),
      byId: Object.fromEntries(list.map((a) => [String(a.id), a])),
      max: maxima(list),
    };
    fillSelect(ctx.selA, list, first.id);
    fillSelect(ctx.selB, list, second.id);
    ctx.selA.addEventListener('change', () => update(ctx));
    ctx.selB.addEventListener('change', () => update(ctx));
    update(ctx);
    return ctx;
  }

  root.VH.home.versus = { init, update, pickDefaults, maxima, FORMATS };

  if (typeof module !== 'undefined' && module.exports) module.exports = root.VH.home.versus;
})();
