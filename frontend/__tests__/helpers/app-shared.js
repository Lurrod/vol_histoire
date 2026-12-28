/* Mise en place commune des tests (jest.config.json, setupFiles).
 *
 * En production, app.min.js charge VH.calendarDate (shared/calendar-date.js)
 * VH.html (shared/html.js) et VH.generation (shared/generation-label.js) sur toutes les pages, avant les modules qui les
 * utilisent. Beaucoup de tests remplacent window.VH par un objet neuf : on y
 * raccroche ces modules à chaque affectation, comme si app.min.js les avait
 * déjà posés. */
// Environnement node (sw.test.js) : pas de window, rien à poser.
if (typeof window !== 'undefined') {
  const shared = {
    calendarDate: require('../../js/shared/calendar-date'),
    html: require('../../js/shared/html'),
    generation: require('../../js/shared/generation-label'),
  };
  let vh = window.VH;
  Object.defineProperty(window, 'VH', {
    configurable: true,
    enumerable: true,
    get: () => vh,
    set: (value) => {
      vh = value;
      if (!value || typeof value !== 'object') return;
      Object.keys(shared).forEach((name) => { if (!value[name]) value[name] = shared[name]; });
    },
  });
  window.VH = vh || {};

  // escapeHtml, fonction globale de js/utils.js : VH.html l'appelle à chaque
  // interpolation. Un test peut toujours la remplacer.
  window.escapeHtml = require('../../js/utils').escapeHtml;
}
