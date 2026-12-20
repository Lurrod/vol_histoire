/* Frise — rendu de la piste horizontale : une section par décennie, ouverte
 * par son panneau de récit, puis une colonne par année (événements au-dessus
 * de l'axe, repère de l'année au milieu, appareils marquants en dessous).
 * Les conflits (conflicts.js) et le tiroir d'une année (sheet.js) sont rendus
 * à part. Même structure que le rendu serveur (backend/utils/timeline-ssr.js). */
(function () {
  window.VH = window.VH || {};
  window.VH.timeline = window.VH.timeline || {};

  function util() { return VH.timeline.util; }
  function data() { return VH.timeline.data; }
  function t(key, fallback, params) { return util().t(key, fallback, params); }

  // Largeur affichée des photos d'appareils (attribut sizes) : liste en
  // dessous de 30em, vignette de 12rem au plus ailleurs.
  const PLANE_SIZES = '(max-width: 29.99em) 5.5rem, 12rem';

  /* Pastille d'un appareil placé à son premier vol : annulé, ou pas encore
   * en service. Rien pour un appareil placé à sa mise en service. */
  function aircraftTag(a) {
    if (a.year_source !== 'first_flight') return '';
    if (a.status === 'Annulé') return t('timeline.tag_cancelled', 'Annulé');
    if (a.status === 'En développement') return t('timeline.tag_in_development', 'En développement');
    return t('timeline.tag_first_flight', '1er vol');
  }

  /* « 17 appareils », « 1 appareil » (et de même pour les événements). */
  function plural(n, base, one, other) {
    return t(`timeline.${base}_${n === 1 ? 'one' : 'other'}`, n === 1 ? one : other, { n: String(n) });
  }

  /* ========================================================================
     APPAREIL MARQUANT (sous l'axe)
     ======================================================================== */

  function renderPlane(a) {
    const name = util().localName(a);
    const country = util().localName(a, 'country_name');
    const tag = aircraftTag(a);
    const img = a.image_url
      ? VH.shared.picture.pictureHtml(a.image_url, { alt: '', loading: 'lazy', width: '320', height: '180', sizes: PLANE_SIZES })
      : '';
    return `
              <li><a class="tl-plane${tag ? ' is-proto' : ''}" href="${VH.shared.buildDetailsPath(a.id, a.name)}" data-morph-id="${Number(a.id)}">
                <span class="tl-plane-img" data-morph="photo">${img}</span>
                <span class="tl-plane-name">${escapeHtml(name)}</span>
                <span class="tl-plane-meta">${escapeHtml(country)}${tag ? ` · <span class="tl-plane-tag">${escapeHtml(tag)}</span>` : ''}</span>
              </a></li>`;
  }

  /* ========================================================================
     ÉVÉNEMENT (au-dessus de l'axe) : le titre est un bouton étiré sur toute
     la carte, qui ouvre le tiroir de l'année.
     ======================================================================== */

  function renderEvent(ev) {
    const u = util();
    const year = u.yearOf(ev.event_date) || '';
    const kind = ev.kind || 'milestone';
    return `
              <article class="tl-event" data-kind="${u.escapeAttr(kind)}">
                <p class="tl-event-meta">
                  <span class="tl-event-kind">${escapeHtml(t(`timeline.kind_${kind}`, ''))}</span>
                  <time datetime="${u.escapeAttr(ev.event_date || '')}">${escapeHtml(u.fmtDate(ev.event_date))}</time>
                </p>
                <h3 class="tl-event-title"><button type="button" class="tl-event-open" data-year="${year}" aria-haspopup="dialog">${escapeHtml(u.localized(ev, 'title'))}</button></h3>
                <p class="tl-event-text">${escapeHtml(u.localized(ev, 'body'))}</p>
              </article>`;
  }

  /* ========================================================================
     COLONNE D'UNE ANNÉE
     ======================================================================== */

  function tickLabel(y) {
    const parts = [String(y.year), plural(y.aircraft.length, 'year_aircraft', 'appareil', 'appareils')];
    if (y.events.length) parts.push(plural(y.events.length, 'year_events', 'événement', 'événements'));
    return parts.join(' — ');
  }

  function renderYear(y) {
    const empty = y.aircraft.length === 0 && y.events.length === 0;
    return `
          <li class="tl-year${empty ? ' is-empty' : ''}" id="y-${y.year}" data-year="${y.year}" data-count="${y.aircraft.length}">
            <div class="tl-year-events">${y.events.map(renderEvent).join('')}
            </div>
            <button type="button" class="tl-tick" data-year="${y.year}" aria-haspopup="dialog" aria-label="${util().escapeAttr(tickLabel(y))}"${empty ? ' disabled' : ''}>
              <span class="tl-tick-bar" aria-hidden="true"></span>
              <span class="tl-tick-year">${y.year}</span>
              <span class="tl-tick-count" aria-hidden="true">${y.aircraft.length || ''}</span>
            </button>
            <ul class="tl-year-planes">${y.featured.map(renderPlane).join('')}
            </ul>
          </li>`;
  }

  /* ========================================================================
     PANNEAU DE RÉCIT (tête de décennie)
     ======================================================================== */

  function warYears(w) {
    if (!Number.isFinite(w.end_year)) return `${w.start_year}–`;
    if (w.end_year === w.start_year) return String(w.start_year);
    return `${w.start_year}–${w.end_year}`;
  }

  /* Conflits qui éclatent pendant la décennie : liste affichée dans le
   * panneau quand la frise passe à la verticale (petits écrans), où les
   * bandes de conflits n'ont plus de place. */
  function renderPanelWars(wars) {
    if (wars.length === 0) return '';
    const items = wars.map(w => `
                <li><a href="/conflits/${encodeURIComponent(w.slug)}"><span>${escapeHtml(util().localName(w))}</span> <span class="tl-panel-wars-years">${escapeHtml(warYears(w))}</span></a></li>`).join('');
    return `
              <div class="tl-panel-wars">
                <h3 class="tl-panel-sub">${escapeHtml(t('timeline.chapter_conflicts_label', 'Conflits qui éclatent'))}</h3>
                <ul>${items}
                </ul>
              </div>`;
  }

  function renderHangarLink(bucket, lens) {
    const n = (bucket.aircraft || []).length;
    if (n === 0) return '';
    const label = t('timeline.hangar_link', `Voir ces ${n} appareils dans le hangar`, { n: String(n), decade: String(bucket.decade) });
    return `
              <a class="tl-hangar-link" href="${util().escapeAttr(data().hangarUrl(bucket.decade, lens))}">
                <span>${escapeHtml(label)}</span><i class="fas fa-arrow-right" aria-hidden="true"></i>
              </a>`;
  }

  function renderPanel(bucket, idx, wars, lens) {
    const dec = bucket.decade;
    // Première année affichée : 1945 pour la décennie « 1940 » (début de la frise).
    const first = Math.max(dec, util().START_YEAR);
    const era = VH.timeline.era.getEra(dec);
    const n = (bucket.aircraft || []).length;
    const filtering = data().isLensActive(lens);
    const empty = filtering && n === 0
      ? `<p class="tl-lens-empty">${escapeHtml(t('timeline.lens_empty_decade', 'Aucun appareil pour ce filtre dans cette décennie.', { lens: [lens.nationLabel, lens.typeLabel].filter(Boolean).join(' · ') }))}</p>`
      : '';
    return `
            <header class="tl-panel">
              <p class="tl-panel-meta">
                <span>${escapeHtml(t('timeline.chapter_label', 'Chapitre'))} · ${String(idx + 1).padStart(2, '0')}</span>
                <span>${first}–${dec + 9}</span>
              </p>
              <p class="tl-panel-decade" aria-hidden="true">${first}</p>
              <p class="tl-panel-label">${escapeHtml(era.label)}</p>
              <h2 class="tl-panel-title" id="ch-${dec}-title">${escapeHtml(era.title)}</h2>
              <p class="tl-panel-text">${escapeHtml(era.narrative)}</p>
              <p class="tl-panel-counts">${escapeHtml(plural((bucket.events || []).length, 'year_events', 'événement', 'événements'))} · ${escapeHtml(plural(n, 'year_aircraft', 'appareil', 'appareils'))}</p>${empty}${renderPanelWars(data().warsOfDecade(wars, dec))}${renderHangarLink(bucket, lens)}
            </header>`;
  }

  /* ========================================================================
     DÉCENNIES
     ======================================================================== */

  function renderChapter(bucket, idx, wars, lens) {
    const dec = bucket.decade;
    const years = data().decadeYears(bucket, util().currentYear());
    return `
        <section class="tl-chapter" id="ch-${dec}" data-decade="${dec}" aria-labelledby="ch-${dec}-title">${renderPanel(bucket, idx, wars, lens)}
          <ol class="tl-years">${years.map(renderYear).join('')}
          </ol>
        </section>`;
  }

  /* Hauteur du trait de densité de chaque année (CSSOM : la CSP interdit
   * les attributs style). */
  function placeDensity(root, max) {
    root.querySelectorAll('.tl-year').forEach(li => {
      const n = Number(li.dataset.count) || 0;
      li.style.setProperty('--d', max > 0 ? (n / max).toFixed(3) : '0');
    });
  }

  /**
   * @param {object[]} decades - décennies (filtrées)
   * @param {object[]} [wars] - conflits (filtrés)
   * @param {object} [lens] - filtre courant { nation, type, nationLabel, typeLabel }
   */
  function renderChapters(decades, wars = [], lens = null) {
    const root = document.getElementById('tl-chapters');
    if (!root) return;
    // La liste des bandes de conflits est remplie par conflicts.js, une fois
    // les colonnes mises en page (leurs positions en dépendent).
    root.innerHTML = decades.map((b, i) => renderChapter(b, i, wars, lens)).join('') +
      `<ul class="tl-wars" id="tl-wars" aria-label="${util().escapeAttr(t('timeline.wars_aria', 'Conflits'))}"></ul>`;
    placeDensity(root, data().maxPerYear(decades));
  }

  /* Message d'état (frise vide, erreur de chargement) à la place des chapitres. */
  function renderMessage(text) {
    const root = document.getElementById('tl-chapters');
    if (root) root.innerHTML = `<p class="tl-empty-msg">${escapeHtml(text)}</p>`;
  }

  const api = {
    aircraftTag,
    plural,
    warYears,
    renderPlane,
    renderEvent,
    renderYear,
    renderPanel,
    renderChapter,
    renderChapters,
    placeDensity,
    renderMessage,
  };
  window.VH.timeline.render = api;

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = api;
  }
})();
