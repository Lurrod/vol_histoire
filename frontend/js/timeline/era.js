/* Frise — textes d'une époque (libellé, titre, récit), lus dans i18n.
 * La frise n'a plus de couleur par décennie : tout est en or champagne. */
(function () {
  window.VH = window.VH || {};
  window.VH.timeline = window.VH.timeline || {};

  function getEra(decade) {
    const t = VH.timeline.util.t;
    return {
      label: t(`timeline.era_${decade}_label2`, ''),
      title: t(`timeline.era_${decade}_title2`, ''),
      narrative: t(`timeline.era_${decade}_narrative`, ''),
    };
  }

  const api = { getEra };
  window.VH.timeline.era = api;

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = api;
  }
})();
