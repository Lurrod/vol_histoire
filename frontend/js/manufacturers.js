/* Pages constructeurs : le contenu est écrit par le serveur
 * (routes/manufacturers-ssr.js). Ici, seulement le compte du visiteur dans
 * l'en-tête et le cas où la langue choisie n'est pas celle qui a été servie
 * (choix mémorisé, URL sans ?lang=) : la page est reprise dans la bonne
 * langue, sans rechargement. */
(function () {
  window.VH = window.VH || {};

  function whenI18nReady(timeoutMs = 3000) {
    const start = Date.now();
    return new Promise((resolve) => {
      (function poll() {
        if (!window.i18n || i18n.isLoaded || Date.now() - start >= timeoutMs) return resolve();
        setTimeout(poll, 30);
      })();
    });
  }

  /** Remplace <main> par sa version dans la langue choisie. */
  async function matchLanguage() {
    const content = document.getElementById('catalogue-content');
    const lang = window.i18n && i18n.currentLang;
    if (!content || !lang || content.dataset.lang === lang) return false;
    const res = await fetch(`${location.pathname}?lang=${encodeURIComponent(lang)}`);
    if (!res.ok) return false;
    const page = new window.DOMParser().parseFromString(await res.text(), 'text/html');
    const main = page.querySelector('main');
    if (!main) return false;
    document.querySelector('main').replaceWith(document.adoptNode(main));
    document.title = page.title;
    return true;
  }

  async function init() {
    await auth.init();
    await whenI18nReady();
    if (window.nav && typeof nav.updateAuthUI === 'function') nav.updateAuthUI();
    // Hors ligne : la page servie reste, lisible dans l'autre langue.
    await matchLanguage().catch(() => false);
  }

  if (typeof module !== 'undefined' && module.exports) {
    module.exports = { init, matchLanguage };
  } else {
    document.addEventListener('DOMContentLoaded', init);
  }
})();
