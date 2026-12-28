/* Section « Pays utilisateurs » : qui a fait voler l'appareil, rangé par
 * statut (en service, retiré, non établi), avec le drapeau, les années de
 * service quand elles sont connues, et les pages qui attestent la liste.
 * Contenu : db_backup/zz_operateurs.sql. Sans liste, la section reste masquée
 * et la fiche ne donne que le nombre d'opérateurs. */
(function () {
  window.VH = window.VH || {};
  window.VH.details = window.VH.details || {};

  const GROUPS = [
    ['active', 'details.operators_active'],
    ['retired', 'details.operators_retired'],
    [null, 'details.operators_unknown'],
  ];

  function flagHtml(code) {
    const alpha2 = (window.VH.shared.ALPHA3_TO_ALPHA2 || {})[code];
    // Décoratif : le nom du pays suit.
    return alpha2
      ? VH.html`<img class="operator-flag" src="/assets/flags/${alpha2}.png" alt="" width="24" height="16" loading="lazy">`
      : VH.html`<span class="operator-flag" aria-hidden="true"></span>`;
  }

  /* « 1965 – 2003 », « depuis 1979 », « dès 1965 », « jusqu'en 2003 ». */
  function yearsLabel({ status, year_start: start, year_end: end }) {
    if (start && end) return start === end ? String(start) : `${start} – ${end}`;
    if (start) return i18n.t(status === 'active' ? 'details.operators_since' : 'details.operators_from', { year: start });
    return end ? i18n.t('details.operators_until', { year: end }) : '';
  }

  function operatorHtml(o) {
    // Aucune espace en fin d'élément : à l'impression, les pays se suivent sur
    // une ligne, séparés par des virgules.
    const details = [['operator-years', yearsLabel(o)], ['operator-note', o.note]]
      .filter(([, text]) => text)
      .map(([className, text]) => VH.html` <span class="${className}">${text}</span>`);
    return VH.html`<li class="operator">${flagHtml(o.code)}<span class="operator-text"><span class="operator-name">${o.name}</span>${details}</span></li>`;
  }

  function groupHtml(operators, [status, labelKey]) {
    const members = operators.filter((o) => (o.status || null) === status);
    if (!members.length) return '';
    return VH.html`<div class="operator-group" data-status="${status || 'unknown'}">
        <h3 class="spec-group-title">${i18n.t(labelKey)} <span class="operator-count">${members.length}</span></h3>
        <ul class="operator-list">${members.map(operatorHtml)}</ul>
      </div>`;
  }

  /* Une entrée par page citée, nommée par son site ; numérotée si le même site
   * est cité plusieurs fois (« nato.int », « nato.int 2 »). */
  function sourceLinks(operators) {
    const seen = new Map();
    return [...new Set(operators.map((o) => o.source))].map((url) => {
      const host = new URL(url).hostname.replace(/^www\./, '');
      const rank = (seen.get(host) || 0) + 1;
      seen.set(host, rank);
      return { url, label: rank > 1 ? `${host} ${rank}` : host };
    });
  }

  function sourcesHtml(operators) {
    const links = sourceLinks(operators);
    return VH.html`<p class="operator-sources"><span>${i18n.t('details.operators_sources')}</span>
      ${links.map(({ url, label }) => VH.html`<a href="${url}" target="_blank" rel="noopener noreferrer">${label}</a>`)}</p>`;
  }

  /** @returns {number} nombre de pays affichés */
  function render(operators) {
    const section = document.getElementById('operators-section');
    const body = document.getElementById('operators-body');
    if (!section || !body) return 0;
    const list = operators || [];
    section.classList.toggle('hidden', list.length === 0);
    if (!list.length) {
      body.replaceChildren();
      return 0;
    }
    body.innerHTML = VH.html`${GROUPS.map((group) => groupHtml(list, group))}${sourcesHtml(list)}`;
    return list.length;
  }

  VH.details.operators = { render, yearsLabel, sourceLinks };

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) module.exports = VH.details.operators;
})();
