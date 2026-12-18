/* VH.home.bento — « 80 ans d’aviation en chiffres ».
 *
 * Remplit les chiffres en direct ([data-stat] : avions, pays, conflits), le
 * compteur odomètre (VH.rollingNumber), les barres par génération et par
 * décennie de mise en service, et le classement des constructeurs.
 * Les barres partent de zéro quand la grille arrive à l'écran ([data-reveal],
 * classes .is-armed puis .is-in) ; la hauteur relative passe par --v (CSSOM,
 * permis par la CSP). */
(function () {
  'use strict';

  const root = typeof window !== 'undefined' ? window : globalThis;
  root.VH = root.VH || {};
  root.VH.home = root.VH.home || {};

  const FEATURE_NAME = 'XB-70 Valkyrie';

  function data() { return root.VH.home.data; }

  function setStats(stats) {
    // Limité au <main> : le pied de page a ses propres compteurs (footer-stats.js).
    root.document.querySelectorAll('main [data-stat]').forEach((node) => {
      const value = stats && stats[node.dataset.stat];
      if (Number.isFinite(value)) node.textContent = data().fmt(value);
    });
  }

  /** Barres verticales : [{ value, label, short? }]. */
  function renderBars(list, items) {
    if (!list) return;
    const { el, fmt } = data();
    const max = Math.max(1, ...items.map((i) => i.value));
    list.replaceChildren(...items.map((item) => {
      const li = el('li');
      const bar = el('span', 'lp-bars__bar');
      bar.style.setProperty('--v', String(item.value / max));
      const key = el('span', 'lp-bars__key', item.label);
      if (item.short) key.dataset.short = item.short;
      li.append(bar, el('span', 'lp-bars__val', fmt(item.value)), key);
      return li;
    }));
  }

  function flagFor(code) {
    const map = root.VH.shared && root.VH.shared.ALPHA3_TO_ALPHA2;
    const alpha2 = map && code ? map[code] : null;
    return alpha2 ? '/assets/flags/' + String(alpha2).toLowerCase() + '.png' : null;
  }

  function renderMakers(list, manufacturers) {
    if (!list || !manufacturers) return;
    const { el, fmt, t } = data();
    const top = manufacturers.top || [];
    const max = Math.max(1, ...top.map((m) => m.count));
    list.replaceChildren(...top.map((m) => {
      const li = el('li');
      const flag = flagFor(m.country_code);
      if (flag) {
        const img = el('img');
        img.src = flag;
        img.alt = '';
        img.width = 20;
        img.height = 20;
        li.append(img);
      }
      const track = el('span', 'lp-ranks__track');
      const bar = el('span', 'lp-ranks__bar');
      bar.style.setProperty('--v', String(m.count / max));
      track.append(bar);
      li.append(el('span', 'lp-ranks__name', m.name), track, el('span', 'lp-ranks__val', fmt(m.count)));
      return li;
    }));
    const note = root.document.getElementById('lp-makers-note');
    if (note && manufacturers.total) note.textContent = t('home.lp.makers_note', { n: fmt(manufacturers.total) });
  }

  function linkFeature(wall) {
    const link = root.document.getElementById('lp-feature');
    const entry = (wall || []).find((w) => w.name === FEATURE_NAME);
    if (link && entry && entry.path) link.href = entry.path;
  }

  function rollCount(total) {
    const node = root.document.getElementById('lp-count');
    const roll = root.VH.rollingNumber;
    if (!node || !Number.isFinite(total)) return;
    if (!roll) { node.textContent = data().fmt(total); return; }
    node.textContent = '';
    roll.set(node, 0);
    root.requestAnimationFrame(() => roll.set(node, total));
  }

  /** Barres et compteur s'animent à l'entrée de la grille à l'écran. */
  function reveal(onShow) {
    const grid = root.document.querySelector('.lp-bento [data-reveal]');
    if (!grid) return;
    const show = () => { grid.classList.add('is-in'); onShow(); };
    if (!('IntersectionObserver' in root)) { show(); return; }
    grid.classList.add('is-armed');
    const io = new root.IntersectionObserver((entries) => {
      if (!entries.some((e) => e.isIntersecting)) return;
      io.disconnect();
      show();
    // Seuil nul + marge basse : une grille plus haute que quatre écrans (zoom
    // fort, paysage sur téléphone) ne pourrait jamais être visible à 25 %.
    }, { threshold: 0, rootMargin: '0px 0px -15% 0px' });
    io.observe(grid);
  }

  function render(home, stats) {
    const doc = root.document;
    const { t } = data();
    setStats(stats);
    renderBars(doc.getElementById('lp-gens'),
      (home.generations || []).map((g) => ({ value: g.count, label: String(g.generation) })));
    renderBars(doc.getElementById('lp-decades'), (home.decades || []).map((d) => ({
      value: d.count,
      label: t('home.lp.decade', { n: d.decade }),
      short: '’' + String(d.decade).slice(2),
    })));
    renderMakers(doc.getElementById('lp-makers'), home.manufacturers);
    linkFeature(home.wall);
    // Silhouette qui relie les cases (js/home/bento-links.js), une fois remplies.
    if (root.VH.home.links) root.VH.home.links.mount(doc.querySelector('.lp-bento__grid'));
    reveal(() => rollCount(stats && stats.airplanes));
  }

  root.VH.home.bento = { render, setStats, renderBars, renderMakers, flagFor };

  if (typeof module !== 'undefined' && module.exports) module.exports = root.VH.home.bento;
})();
