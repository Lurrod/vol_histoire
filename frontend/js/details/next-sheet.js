/* « Fiche suivante », en bas de page : l'appareil qui a remplacé celui-ci
 * dans sa lignée. Au clic, sa photo grandit jusqu'à celle de la nouvelle
 * fiche (shared/view-morph.js) ; data-morph-from distingue ce bloc de la
 * carte « Successeur » plus haut, qui montre le même appareil. Masqué quand
 * l'appareil n'a pas de successeur.
 * Même balisage que le rendu serveur (backend/utils/details-body-ssr.js). */
(function () {
  window.VH = window.VH || {};
  window.VH.details = window.VH.details || {};

  function placeholder() {
    return `/assets/logo/placeholder-airplane-${i18n.currentLang === 'en' ? 'en' : 'fr'}.svg`;
  }

  function render(a) {
    const section = document.getElementById('next-sheet');
    if (!section) return;
    const id = Number(a.successor_id);
    if (!id || !a.successor_name) {
      section.hidden = true;
      section.replaceChildren();
      return;
    }
    const href = `/details/${VH.details.data.slugify(a.successor_name)}-${id}`;
    const picture = VH.shared.picture.pictureHtml(a.successor_image || placeholder(), {
      alt: '', loading: 'lazy', width: '640', height: '400', sizes: '(min-width: 40em) 15rem, 40vw',
    });
    section.innerHTML = VH.html`<a class="next-sheet-link" href="${href}" data-morph-id="${id}" data-morph-from="next">
        <div class="next-sheet-photo" data-morph="photo">${picture}</div>
        <div class="next-sheet-text">
          <span class="next-sheet-label">${i18n.t('details.next_sheet')}</span>
          <span class="next-sheet-name">${a.successor_name}</span>
          <span class="next-sheet-note">${i18n.t('details.next_sheet_note')} <i class="fas fa-arrow-right" aria-hidden="true"></i></span>
        </div>
      </a>`;
    section.hidden = false;
  }

  VH.details.nextSheet = { render };

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = VH.details.nextSheet;
  }
})();
