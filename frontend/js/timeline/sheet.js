/* Frise — tiroir d'une année : ses événements en entier, les conflits en
 * cours et tous ses appareils. S'ouvre depuis le repère de l'année sur l'axe
 * ou depuis la carte d'un événement ; ← / → passent à l'année voisine.
 * <dialog> natif (piège du focus, Échap) ; la fermeture joue la sortie
 * animée (VH.motion.exit) avant de fermer réellement. */
(function () {
  window.VH = window.VH || {};
  window.VH.timeline = window.VH.timeline || {};

  function util() { return VH.timeline.util; }
  function data() { return VH.timeline.data; }
  function render() { return VH.timeline.render; }
  function t(key, fallback, params) { return util().t(key, fallback, params); }

  // État courant : années disponibles (vue filtrée) et conflits.
  let years = [];
  let wars = [];
  let lens = null;
  let opener = null;
  let cancelExit = null;

  /* Toutes les années de la vue, à plat : { year, decade, events, aircraft }. */
  function flatten(decades) {
    const end = util().currentYear();
    return decades.flatMap(b => data().decadeYears(b, end).map(y => ({ ...y, decade: b.decade })));
  }

  /* ========================================================================
     CONTENU (nœuds DOM : aucun HTML interpolé)
     ======================================================================== */

  function el(tag, cls, text) { return util().el(tag, cls, text); }

  function icon(name) {
    const i = el('i', `fas fa-${name}`);
    i.setAttribute('aria-hidden', 'true');
    return i;
  }

  function link(cls, href) {
    const a = el('a', cls);
    a.href = href;
    return a;
  }

  /* « Russie · 1er vol » : pays, puis pastille dorée éventuelle. */
  function meta(cls, country, tag, tagCls) {
    const node = el('span', cls, country);
    if (tag) node.append(' · ', el('span', tagCls, tag));
    return node;
  }

  function renderChip(a) {
    const tag = render().aircraftTag(a);
    const chip = link(`tl-chip${tag ? ' is-proto' : ''}`, VH.shared.buildDetailsPath(a.id, a.name));
    const img = el('span', 'tl-chip-img');
    img.setAttribute('aria-hidden', 'true');
    if (a.image_url) img.append(util().thumb(a.image_url, 64, 43));
    const text = el('span', 'tl-chip-text');
    text.append(el('span', 'tl-chip-name', util().localName(a)),
      meta('tl-chip-meta', util().localName(a, 'country_name'), tag, 'tl-chip-tag'));
    chip.append(img, text);
    const li = el('li');
    li.append(chip);
    return li;
  }

  function renderEventPlane(airplane) {
    const a = link('tl-sheet-plane', VH.shared.buildDetailsPath(airplane.id, airplane.name));
    const img = el('span', 'tl-sheet-plane-img');
    if (airplane.image_url) img.append(util().thumb(airplane.image_url, 96, 64));
    a.append(img, el('span', 'tl-sheet-plane-name', util().localName(airplane)), icon('arrow-right'));
    return a;
  }

  function eventMeta(ev) {
    const p = el('p', 'tl-event-meta');
    const time = el('time', '', util().fmtDate(ev.event_date));
    time.dateTime = ev.event_date || '';
    p.append(el('span', 'tl-event-kind', t(`timeline.kind_${ev.kind || 'milestone'}`, '')), ' ', time);
    return p;
  }

  function renderEvent(ev) {
    const u = util();
    const article = el('article', 'tl-sheet-event');
    article.append(eventMeta(ev),
      el('h3', 'tl-sheet-event-title', u.localized(ev, 'title')),
      el('p', 'tl-sheet-event-text', u.localized(ev, 'body')));
    const author = u.localized(ev, 'quote_author');
    if (author) article.append(el('cite', 'tl-sheet-event-author', `— ${author}`));
    if (ev.airplane) article.append(renderEventPlane(ev.airplane));
    return article;
  }

  function renderWar(w) {
    const a = link('tl-sheet-war', `/conflits/${encodeURIComponent(w.slug)}`);
    a.append(el('span', 'tl-sheet-war-name', util().localName(w)),
      el('span', 'tl-sheet-war-years', render().warYears(w)));
    const li = el('li');
    li.append(a);
    return li;
  }

  function section(title, ...children) {
    const node = el('section', 'tl-sheet-section');
    node.append(el('h3', 'tl-sheet-sub', title), ...children);
    return node;
  }

  function list(cls, items) {
    const ul = el('ul', cls);
    ul.append(...items);
    return ul;
  }

  /* Contenu du tiroir d'une année : événements, appareils, conflits en
   * cours, lien vers le hangar. Renvoie une liste de nœuds. */
  function renderBody(y) {
    const active = data().warsActiveIn(wars, y.year, util().currentYear());
    const parts = [];
    if (y.events.length) parts.push(section(t('timeline.sheet_events', 'Événements'), ...y.events.map(renderEvent)));
    if (y.aircraft.length) {
      parts.push(section(render().plural(y.aircraft.length, 'year_aircraft', 'appareil', 'appareils'),
        list('tl-chips', y.aircraft.map(renderChip))));
    } else {
      parts.push(el('p', 'tl-sheet-empty', t('timeline.sheet_empty', 'Aucun appareil cette année.')));
    }
    if (active.length) parts.push(section(t('timeline.sheet_wars', 'Conflits en cours'), list('tl-sheet-wars', active.map(renderWar))));
    const hangar = link('tl-hangar-link', data().hangarUrl(y.decade, lens));
    hangar.append(el('span', '', t('timeline.sheet_hangar', `Les années ${y.decade} dans le hangar`, { decade: String(y.decade) })), icon('arrow-right'));
    parts.push(hangar);
    return parts;
  }

  /* Année voisine qui a quelque chose à montrer (sens -1 ou +1). */
  function neighbour(year, dir) {
    const idx = years.findIndex(y => y.year === year);
    for (let i = idx + dir; i >= 0 && i < years.length; i += dir) {
      if (years[i].aircraft.length || years[i].events.length) return years[i];
    }
    return null;
  }

  function fill(dlg, y) {
    dlg.dataset.year = String(y.year);
    dlg.querySelector('#tl-sheet-title').textContent = String(y.year);
    const meta = [render().plural(y.aircraft.length, 'year_aircraft', 'appareil', 'appareils')];
    if (y.events.length) meta.push(render().plural(y.events.length, 'year_events', 'événement', 'événements'));
    dlg.querySelector('.tl-sheet-meta').textContent = meta.join(' · ');
    const body = dlg.querySelector('.tl-sheet-body');
    body.replaceChildren(...renderBody(y));
    body.scrollTop = 0;
    const prev = neighbour(y.year, -1);
    const next = neighbour(y.year, 1);
    const prevBtn = dlg.querySelector('[data-sheet="prev"]');
    const nextBtn = dlg.querySelector('[data-sheet="next"]');
    prevBtn.disabled = !prev;
    nextBtn.disabled = !next;
    prevBtn.dataset.year = prev ? String(prev.year) : '';
    nextBtn.dataset.year = next ? String(next.year) : '';
    prevBtn.querySelector('.tl-sheet-nav-year').textContent = prev ? String(prev.year) : '';
    nextBtn.querySelector('.tl-sheet-nav-year').textContent = next ? String(next.year) : '';
  }

  /* ========================================================================
     OUVERTURE / FERMETURE
     ======================================================================== */

  function dialog() { return document.getElementById('tl-sheet'); }

  function finishClose() {
    const dlg = dialog();
    cancelExit = null;
    if (!dlg) return;
    dlg.classList.remove('is-closing');
    if (dlg.open) dlg.close();
    if (opener && document.contains(opener)) opener.focus({ preventScroll: true });
    opener = null;
  }

  function close() {
    const dlg = dialog();
    if (!dlg || !dlg.open || cancelExit) return;
    let done = false;
    const cancel = VH.motion && VH.motion.exit
      ? VH.motion.exit(dlg, () => { done = true; finishClose(); })
      : (finishClose(), null);
    if (!done && cancel) cancelExit = cancel;
  }

  function open(year, from) {
    const dlg = dialog();
    const y = years.find(item => item.year === Number(year));
    if (!dlg || !y) return false;
    if (cancelExit) { cancelExit(); cancelExit = null; dlg.classList.remove('is-closing'); }
    if (from) opener = from;
    fill(dlg, y);
    if (!dlg.open) {
      try { dlg.showModal(); } catch { dlg.setAttribute('open', ''); }
    }
    return true;
  }

  function bind(dlg) {
    if (dlg.dataset.bound) return;
    dlg.dataset.bound = '1';
    dlg.querySelector('.tl-sheet-close').addEventListener('click', close);
    dlg.addEventListener('cancel', e => { e.preventDefault(); close(); });
    // Clic sur le voile (hors du panneau) : fermeture.
    dlg.addEventListener('click', e => { if (e.target === dlg) close(); });
    dlg.querySelectorAll('[data-sheet]').forEach(btn => {
      btn.addEventListener('click', () => { if (btn.dataset.year) open(btn.dataset.year); });
    });
    dlg.addEventListener('keydown', e => {
      if (e.altKey || e.ctrlKey || e.metaKey) return;
      if (e.target && e.target.closest && e.target.closest('input, select, textarea')) return;
      const dir = { ArrowLeft: 'prev', ArrowRight: 'next' }[e.key];
      const btn = dir && dlg.querySelector(`[data-sheet="${dir}"]`);
      if (btn && !btn.disabled) { e.preventDefault(); btn.click(); }
    });
  }

  /* Délégation : repères de l'axe et titres d'événements de la piste. */
  function bindTrack(track) {
    if (!track || track.dataset.sheetBound) return;
    track.dataset.sheetBound = '1';
    track.addEventListener('click', e => {
      const trigger = e.target.closest && e.target.closest('.tl-tick, .tl-event-open');
      if (!trigger || trigger.disabled) return;
      open(trigger.dataset.year, trigger);
    });
  }

  /** Données de la vue courante (rappelé à chaque filtre ou langue). */
  function update(decades, viewWars, viewLens) {
    years = flatten(decades);
    wars = viewWars || [];
    lens = viewLens || null;
    const dlg = dialog();
    if (!dlg) return;
    bind(dlg);
    bindTrack(document.getElementById('tl-chapters'));
    // Tiroir ouvert pendant un changement de filtre ou de langue : relu.
    if (dlg.open && !cancelExit) {
      const y = years.find(item => item.year === Number(dlg.dataset.year));
      if (y) fill(dlg, y); else close();
    }
  }

  function _reset() { years = []; wars = []; lens = null; opener = null; cancelExit = null; }

  const api = { flatten, renderBody, neighbour, update, open, close, _reset };
  window.VH.timeline.sheet = api;

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = api;
  }
})();
