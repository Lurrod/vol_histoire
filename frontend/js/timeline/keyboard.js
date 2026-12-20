/* Frise — clavier : ← / → d'année en année, ↓ / PageDown / Espace et
 * ↑ / PageUp de décennie en décennie, Début / Fin aux deux bouts.
 * Au bout de la frise, la touche rend la main à la page (pied de page). */
(function () {
  window.VH = window.VH || {};
  window.VH.timeline = window.VH.timeline || {};

  const KEY_ACTIONS = {
    ArrowRight: ['year', 1], ArrowLeft: ['year', -1],
    ArrowDown: ['decade', 1], PageDown: ['decade', 1], ' ': ['decade', 1],
    ArrowUp: ['decade', -1], PageUp: ['decade', -1],
    Home: ['edge', -1], End: ['edge', 1],
  };

  function keyAction(key) {
    return Object.prototype.hasOwnProperty.call(KEY_ACTIONS, key) ? KEY_ACTIONS[key] : null;
  }

  /* Une touche reçue par un contrôle lui appartient : flèches d'une liste
   * déroulante, saisie d'un champ, tiroir ouvert, Espace d'un bouton ou d'un
   * lien. Les flèches sur un bouton ou un lien de la frise (repère d'année,
   * carte cliquée) n'ont pas d'effet natif : elles font avancer la frise. */
  function isInteractive(target, key) {
    if (!target || !target.closest) return false;
    if (target.closest('input, select, textarea, dialog, [contenteditable], [role="combobox"], [role="listbox"], [role="option"]')) return true;
    return key === ' ' && Boolean(target.closest('a, button'));
  }

  function edge(dir) {
    const f = VH.timeline.frise;
    if (!f.isHorizontal()) {
      if (dir < 0) window.scrollTo({ top: 0, behavior: VH.timeline.util.scrollBehavior() });
      return dir < 0;
    }
    if (f.atEdge(dir)) return false;
    f.scrollToX(dir < 0 ? 0 : Number.MAX_SAFE_INTEGER);
    return true;
  }

  /* Exécute l'action ; renvoie faux quand il n'y a plus rien dans ce sens
   * (la touche garde alors son effet natif). */
  function run(action) {
    const [unit, dir] = action;
    if (unit === 'edge') return edge(dir);
    return VH.timeline.frise.step(dir, unit);
  }

  function initKeyboard() {
    window.addEventListener('keydown', e => {
      if (e.defaultPrevented || e.altKey || e.ctrlKey || e.metaKey || e.shiftKey) return;
      if (isInteractive(e.target, e.key)) return;
      const action = keyAction(e.key);
      if (!action) return;
      if (run(action)) e.preventDefault();
    });
  }

  const api = { keyAction, isInteractive, run, initKeyboard };
  window.VH.timeline.keyboard = api;

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = api;
  }
})();
