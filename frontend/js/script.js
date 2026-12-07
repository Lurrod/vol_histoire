/* Accueil — point d'entrée.
 * Les modules VH.home.* (js/home/) sont concaténés avant ce fichier dans
 * home.min.js (scripts/build-js.js) ; la carte des nations (nations-map.js)
 * se monte seule à l'approche de sa section. En-tête, menu, langue et
 * déconnexion → nav.js.
 *
 * Les données (/api/home, /api/stats) partent AVANT auth.init() : ces routes
 * publiques n'ont pas besoin de la session. Sans réponse, les sections qui en
 * dépendent (bento compris) sont masquées ; le hero, la carte et l'appel final restent. */
document.addEventListener('DOMContentLoaded', async () => {
  const home = VH.home;
  const pending = home.data.load();
  // Rejet traité plus bas : on évite l'avertissement « non géré » pendant auth.init().
  pending.catch(() => {});

  await auth.init();
  await home.data.whenI18nReady();

  let payload;
  try {
    payload = await pending;
  } catch (err) {
    console.warn('Accueil : données indisponibles', err);
    document.querySelectorAll('.lp-bento, .lp-compare, .lp-wall, .lp-frise').forEach((s) => { s.hidden = true; });
    return;
  }

  home.bento.render(payload.home, payload.stats);
  home.versus.init(payload.home.compare);
  home.wall.render(payload.home.wall);
  home.frise.render(payload.home.wars);
});
