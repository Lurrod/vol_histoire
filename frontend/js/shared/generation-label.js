/* VH.generation — nom d'une génération d'appareils dans la langue affichée :
 * « 4e Génération » / « 4th generation » (filtres), « 4e Gén » / « 4th gen »
 * (pastille des cartes), « 4e génération » (fiche) ; « 1re » pour la première.
 * Même règle côté serveur : backend/utils/details-hero-ssr.js. La langue est connue dès le démarrage d'i18n.js,
 * avant le dictionnaire : aucun libellé à reprendre ensuite. */
(function () {
  const root = typeof window !== 'undefined' ? window : globalThis;
  root.VH = root.VH || {};

  const SUFFIXES = ['st', 'nd', 'rd'];
  const isEnglish = () => Boolean(root.i18n) && root.i18n.currentLang === 'en';
  const ordinal = (g) => `${g}${SUFFIXES[Number(g) - 1] || 'th'}`;
  const frenchRank = (g) => `${g}${Number(g) === 1 ? 're' : 'e'}`;

  const label = (g) => (isEnglish() ? `${ordinal(g)} generation` : `${frenchRank(g)} Génération`);
  const badge = (g) => (isEnglish() ? `${ordinal(g)} gen` : `${frenchRank(g)} Gén`);
  const text = (g) => (isEnglish() ? `${ordinal(g)} generation` : `${frenchRank(g)} génération`);

  root.VH.generation = { label, badge, text };
  if (typeof module !== 'undefined' && module.exports) module.exports = root.VH.generation;
})();
