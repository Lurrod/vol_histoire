/* Valeurs calculées à partir des colonnes d'un appareil, communes à la fiche
 * technique (details/render.js) et au comparateur (shared/compare-view.js).
 *
 * La poussée est stockée PAR MOTEUR (B-52 : 8 × 75,6 kN) ; la plus forte des
 * deux (post-combustion si elle existe) sert aux totaux et au rapport. Les
 * rapports sont pris à la masse maximale au décollage, seule masse
 * « chargée » connue pour tout le catalogue — le libellé le dit. */
(function () {
  window.VH = window.VH || {};
  window.VH.shared = window.VH.shared || {};

  const G = 9.80665;
  /* Motorisation mixte, écrite « A + 8 B » ou « A (+ 2 B d'appoint) »
   * (Mirage III V, Do 31, Yak-38, Trident…) : la poussée stockée est celle
   * du moteur principal, la multiplier par le nombre de moteurs serait faux. */
  const MIXED_ENGINES = /\s\+\s|\(\+/;

  /* Nombre strictement positif (l'API renvoie des nombres, des chaînes pour
   * les BIGINT, ou null) ; null sinon. */
  function positive(v) {
    if (v == null || v === '') return null;
    const n = Number(v);
    return Number.isFinite(n) && n > 0 ? n : null;
  }

  const isMixed = (a) => MIXED_ENGINES.test(String(a.engine_name || ''));

  const maxThrust = (a) => positive(a.thrust_wet) || positive(a.thrust_dry);

  function totalThrust(a) {
    if (isMixed(a)) return null;
    const per = maxThrust(a);
    const count = positive(a.engine_count);
    return per && count ? per * count : null;
  }

  function payload(a) {
    const mtow = positive(a.mtow);
    const empty = positive(a.empty_weight);
    return mtow && empty && mtow > empty ? mtow - empty : null;
  }

  function wingLoading(a) {
    const mtow = positive(a.mtow);
    const area = positive(a.wing_area);
    return mtow && area ? mtow / area : null;
  }

  function thrustToWeight(a) {
    const total = totalThrust(a);
    const mtow = positive(a.mtow);
    return total && mtow ? (total * 1000) / (mtow * G) : null;
  }

  window.VH.shared.aircraftFigures = {
    positive, isMixed, maxThrust, totalThrust, payload, wingLoading, thrustToWeight,
  };

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = window.VH.shared.aircraftFigures;
  }
})();
