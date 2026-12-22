/* Comparateur : rendu de la modale (en-têtes de colonnes et groupes de lignes).
 * Fonctions pures — des fiches en entrée, des fragments VH.html en sortie ;
 * la sélection, la barre et les animations restent dans shared/compare.js. */
(function () {
  window.VH = window.VH || {};
  window.VH.shared = window.VH.shared || {};

  /* Libellé traduit, ou son repli français si la traduction manque. */
  function t(key, fallback, vars) {
    const fill = (str) => String(str).replace(/\{(\w+)\}/g, (m, k) => (vars && k in vars ? vars[k] : m));
    if (!window.i18n || typeof i18n.t !== 'function') return fill(fallback);
    const out = i18n.t(key, vars || {});
    return out === key ? fill(fallback) : out;
  }

  const dash = () => VH.html`<span class="cmp-dash">—</span>`;

  /* Nombre dans la langue du site. L'espace fine des milliers (U+202F)
   * disparaît entre des « 1 » serrés : espace insécable ordinaire. */
  function formatNumber(v, digits = 2) {
    const lang = window.i18n && i18n.currentLang === 'en' ? 'en' : 'fr';
    return new Intl.NumberFormat(lang, { maximumFractionDigits: digits }).format(v).replace(/\u202f/g, '\u00a0');
  }

  function fmt(v, suffix) {
    if (v == null || v === '') return dash();
    return VH.html`${String(v)}${suffix && VH.html`<span class="cmp-unit"> ${suffix}</span>`}`;
  }

  function yearFrom(dateStr) {
    return window.VH.calendarDate.year(dateStr);
  }

  // Valeur numérique d'une colonne, ou NaN si elle est absente : Number(null)
  // et Number('') valent 0, et une donnée inconnue serait alors comptée comme
  // la meilleure (poids à vide le plus bas) ou dessinée en barre à 0 %.
  function numeric(raw) {
    if (raw == null || (typeof raw === 'string' && raw.trim() === '')) return NaN;
    return Number(raw);
  }

  function extreme(items, key, highest) {
    let best = null;
    items.forEach((item) => {
      const v = numeric(item[key]);
      if (isNaN(v)) return;
      if (best === null || (highest ? v > best : v < best)) best = v;
    });
    return best;
  }

  function bestClass(items, item, key, higherIsBetter) {
    const v = numeric(item[key]);
    if (isNaN(v)) return '';
    const target = extreme(items, key, higherIsBetter);
    return (target !== null && v === target) ? ' cmp-best' : '';
  }

  // Les dimensions dynamiques passent par data-* puis par l'API DOM :
  // un attribut style="..." serait bloqué par la CSP.
  function barHtml(value, max, color) {
    if (value == null || isNaN(value) || max == null || max === 0) return '';
    const pct = Math.min(Math.round((value / max) * 100), 100);
    return VH.html`<div class="cmp-bar-track"><div class="cmp-bar-fill" data-pct="${pct}" data-bg="${color || 'var(--gold)'}"></div></div>`;
  }

  function applyCssVars(root) {
    root.querySelectorAll('.cmp-bar-fill[data-pct]').forEach((el) => {
      el.style.width = el.dataset.pct + '%';
      el.style.background = el.dataset.bg || 'var(--gold)';
    });
    root.querySelectorAll('[data-cmp-cols]').forEach((el) => {
      el.style.setProperty('--cmp-cols', el.dataset.cmpCols);
    });
  }

  const chip = (icon, text) => (text ? VH.html`<span class="cmp-chip"><i class="fas fa-${icon}"></i> ${text}</span>` : '');

  /** En-tête d'une colonne : retrait, photo, noms, étiquettes. */
  function headHtml(a) {
    const removeLabel = t('hangar.compare_remove_named', 'Retirer {name} du comparateur', { name: a.name || '' });
    const photo = a.image_url
      ? VH.shared.picture.pictureHtml(a.image_url, { alt: a.name || '', loading: 'lazy', width: '300', height: '200' })
      : VH.html`<div class="cmp-img-placeholder"><i class="fas fa-plane"></i></div>`;
    const generation = a.generation ? VH.html`<span class="cmp-chip cmp-chip-accent">Gen ${a.generation}</span>` : '';
    return VH.html`<div class="cmp-col-head" data-cmp-id="${a.id}">${[
      VH.html`<button type="button" class="cmp-remove" data-remove="${a.id}" aria-label="${removeLabel}"><i class="fas fa-times"></i></button>`,
      VH.html`<div class="cmp-img-wrap">${photo}</div>`,
      VH.html`<div class="cmp-col-title"><h3>${a.name || '—'}</h3>${a.complete_name ? VH.html`<p>${a.complete_name}</p>` : ''}</div>`,
      VH.html`<div class="cmp-col-meta">${chip('globe', a.country_name)}${generation}${chip('tags', a.type_name)}</div>`,
    ]}</div>`;
  }

  /* Lecteurs d'écran (A11Y-003) : les colonnes sont des div sans sémantique
   * de tableau ; chaque valeur est donc précédée du nom de son appareil, et
   * la meilleure valeur, signalée à l'œil par la couleur et l'étoile, est
   * aussi annoncée en texte. Invisible à l'écran (.sr-only). */
  function cellHtml(a, extraClass, content) {
    return VH.html`<div class="cmp-cell${extraClass}" data-cmp-id="${a.id}"><span class="sr-only">${a.name} : </span>${content}</div>`;
  }

  function rowHtml(label, cells, extraClass = '') {
    return VH.html`<div class="cmp-row${extraClass}" data-cmp-cols="${cells.length}"><div class="cmp-row-label">${label}</div>${cells}</div>`;
  }

  /** Ligne chiffrée avec barre ; higherIsBetter = null : aucune valeur n'est
   * « la meilleure » (une envergure, un nombre d'exemplaires). */
  function perfRow(items, label, key, unit, higherIsBetter) {
    const max = extreme(items, key, true) || 1;
    return rowHtml(label, items.map((a) => {
      const v = numeric(a[key]);
      if (isNaN(v)) return cellHtml(a, ' cmp-cell-perf', dash());
      const best = higherIsBetter === null ? '' : bestClass(items, a, key, higherIsBetter);
      return cellHtml(a, ` cmp-cell-perf${best}`, [
        fmt(formatNumber(v), unit),
        best && VH.html`<span class="sr-only"> (${t('hangar.compare_best', 'meilleure valeur')})</span>`,
        barHtml(v, max, best ? 'var(--gold)' : 'rgba(255,255,255,0.12)'),
      ]);
    }));
  }

  function textRow(items, label, read) {
    return rowHtml(label, items.map((a) => cellHtml(a, '', fmt(read(a)))));
  }

  function tagRow(items, label, key) {
    return rowHtml(label, items.map((a) => {
      const list = a[key] || [];
      if (list.length === 0) return cellHtml(a, '', dash());
      return cellHtml(a, ' cmp-cell-tags', list.map((x) => VH.html`<span class="cmp-tag">${x.name}</span>`));
    }), ' cmp-row-tags');
  }

  function groupHtml(title, icon, rows) {
    return VH.html`<div class="cmp-group"><div class="cmp-group-header"><i class="fas ${icon}"></i><span>${title}</span></div>${rows}</div>`;
  }

  /* Années de production ; « – » ouvert si elle se poursuit (fin inconnue
   * ou en cours, comme sur la fiche). */
  function productionYears(a) {
    if (!a.production_start) return null;
    if (Number(a.production_end) === Number(a.production_start)) return String(a.production_start);
    return `${a.production_start} – ${a.production_end || t('details.prod_today', 'aujourd’hui')}`;
  }

  const swatchHtml = (slot) => VH.html`<svg class="cmp-swatch" viewBox="0 0 40 8" width="40" height="8" aria-hidden="true" focusable="false"><line class="cmp-line cmp-line-${slot}" x1="1.5" y1="4" x2="38.5" y2="4"/></svg>`;

  /** Profils de capacités superposés : un trait par appareil (couleur ET
   * motif), sa légende, puis les cinq notes en lignes — la version lisible
   * du dessin. Vide si les listes d'un appareil n'ont pas pu être chargées. */
  function profileHtml(items) {
    const profile = VH.shared.capabilityProfile;
    const ready = items.filter((a) => a.profileReady);
    if (ready.length === 0) return '';
    const scores = new Map(ready.map((a) => [a, profile.scores(a, a)]));
    const shapes = ready.map((a) => VH.html`<polygon class="cmp-line cmp-shape cmp-line-${a.slot}" points="${profile.polygonPoints(scores.get(a))}"/>`);
    const chart = VH.html`<div class="cmp-profile">
        <svg class="cmp-profile-svg" viewBox="-52 18 404 238" aria-hidden="true" focusable="false">${profile.gridHtml()}${shapes}${profile.labelsHtml()}</svg>
        <ul class="cmp-profile-legend">${ready.map((a) => VH.html`<li>${swatchHtml(a.slot)}<span>${a.name}</span></li>`)}</ul>
      </div>`;
    const rows = profile.AXES.map((axis, i) => rowHtml(profile.axisLabel(axis), items.map((a) => cellHtml(a, '',
      scores.has(a) ? profile.percent(scores.get(a)[i]) : dash()))));
    return groupHtml(t('details.radar_title', 'Profil de capacités'), 'fa-chart-area', [chart, rows]);
  }

  /** Fiche complétée des valeurs calculées (poussée de tous les moteurs). */
  const withFigures = (a) => Object.assign({}, a, { total_thrust: VH.shared.aircraftFigures.totalThrust(a) });

  function groupsHtml(aircraft) {
    const items = aircraft.map(withFigures);
    return [
      profileHtml(items),
      groupHtml(t('hangar.compare_classification', 'Classification'), 'fa-tags', [
        textRow(items, t('hangar.compare_manufacturer', 'Constructeur'), (a) => a.manufacturer_name),
        textRow(items, t('hangar.compare_type', 'Type'), (a) => a.type_name),
        textRow(items, t('hangar.compare_status', 'Statut'), (a) => a.status),
      ]),
      groupHtml(t('hangar.compare_timeline', 'Chronologie'), 'fa-calendar', [
        textRow(items, t('hangar.compare_concept', 'Conception'), (a) => yearFrom(a.date_concept)),
        textRow(items, t('hangar.compare_first_flight', 'Premier vol'), (a) => yearFrom(a.date_first_fly)),
        textRow(items, t('hangar.compare_service', 'Mise en service'), (a) => yearFrom(a.date_operationel || a.date_operational)),
      ]),
      groupHtml(t('hangar.compare_performance', 'Performances'), 'fa-gauge-high', [
        perfRow(items, t('hangar.compare_speed', 'Vitesse max'), 'max_speed', 'km/h', true),
        perfRow(items, t('hangar.compare_mach', 'Mach max'), 'mach_max', null, true),
        perfRow(items, t('hangar.compare_ceiling', 'Plafond'), 'service_ceiling', 'm', true),
        perfRow(items, t('hangar.compare_range', 'Portée max'), 'max_range', 'km', true),
        perfRow(items, t('hangar.compare_thrust', 'Poussée totale'), 'total_thrust', 'kN', true),
        perfRow(items, t('hangar.compare_weight', 'Poids à vide'), 'empty_weight', 'kg', false),
      ]),
      groupHtml(t('hangar.compare_dimensions', 'Dimensions'), 'fa-ruler-combined', [
        perfRow(items, t('hangar.compare_length', 'Longueur'), 'length', 'm', null),
        perfRow(items, t('hangar.compare_wingspan', 'Envergure'), 'wingspan', 'm', null),
        perfRow(items, t('hangar.compare_height', 'Hauteur'), 'height', 'm', null),
      ]),
      groupHtml(t('hangar.compare_production', 'Production'), 'fa-industry', [
        perfRow(items, t('hangar.compare_units', 'Exemplaires'), 'units_built', null, null),
        textRow(items, t('hangar.compare_production_years', 'Années'), productionYears),
      ]),
      groupHtml(t('hangar.compare_armament', 'Armement'), 'fa-burst',
        tagRow(items, t('hangar.compare_weapons', 'Systèmes'), 'armament')),
      groupHtml(t('hangar.compare_tech', 'Technologies'), 'fa-microchip',
        tagRow(items, t('hangar.compare_systems', 'Systèmes'), 'tech')),
    ];
  }

  window.VH.shared.compareView = { headHtml, groupsHtml, applyCssVars };

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = window.VH.shared.compareView;
  }
})();
