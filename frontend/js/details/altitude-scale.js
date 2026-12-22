/* Fiche technique : l'altitude maximale de l'appareil sur une échelle graduée
 * en mètres, face à l'Everest et à un avion de ligne en croisière. Chaque nom
 * est posé sur ce qu'il désigne, et une phrase donne les écarts. */
(function () {
  window.VH = window.VH || {};
  window.VH.details = window.VH.details || {};

  /* Everest : 8 848,86 m (mesure sino-népalaise de décembre 2020). Croisière
   * d'un avion de ligne : environ 36 000 pieds, soit 11 000 m. */
  const EVEREST = 8849;
  const AIRLINER = 11000;
  /* Haut du graphique : un peu d'air au-dessus du plus haut des trois. */
  const MIN_TOP = 12000;
  const HEADROOM = 1.04;
  /* Graduations rondes, cinq au plus au-dessus du sol. */
  const STEPS = [5000, 10000, 20000, 50000];
  const MAX_TICKS = 5;

  const toNumber = (v) => (v == null || v === '' ? NaN : Number(v));

  /** Altitudes graduées, du sol au haut du graphique. */
  function ticks(top) {
    const step = STEPS.find((s) => top / s <= MAX_TICKS) || STEPS[STEPS.length - 1];
    return Array.from({ length: Math.floor(top / step) + 1 }, (_, i) => i * step);
  }

  /** Phrase qui compare le plafond aux deux repères. */
  function altitudeSentence(ceiling, num) {
    const m = (v) => `${num(Math.abs(v), 0)}\u00a0m`;
    const overEverest = ceiling - EVEREST;
    const overAirliner = ceiling - AIRLINER;
    let key = 'below_both';
    if (overAirliner > 0) key = 'above_both';
    else if (overAirliner === 0) key = 'at_airliner';
    else if (overEverest >= 0) key = 'between';
    return i18n.t(`details.altitude_${key}`, { everest: m(overEverest), airliner: m(overAirliner) });
  }

  const PEAK = VH.html`<svg class="alt-peak" viewBox="0 0 100 100" preserveAspectRatio="none" aria-hidden="true" focusable="false"><path d="M0,100L18,68L26,73L50,0L62,30L68,27L84,66L90,63L100,100Z"/><path class="alt-snow" d="M41,27L50,0L60.5,26L55,22L50,32L46,23Z"/></svg>`;
  const STEM = VH.html`<span class="alt-stem" aria-hidden="true"></span>`;

  function markHtml(kind, label, metres, num) {
    const flying = kind !== 'everest';
    return VH.html`<li class="alt-mark alt-mark-${kind}" data-metres="${metres}">${flying ? STEM : PEAK}<span class="alt-point"><span class="alt-name">${label}</span> <span class="alt-value">${num(metres, 0)}\u00a0m</span>${flying ? VH.html`<i class="fas fa-plane" aria-hidden="true"></i>` : ''}</span></li>`;
  }

  /** Remplit la figure, ou la masque si le plafond est inconnu. */
  function render(a) {
    const figure = document.getElementById('altitude-scale');
    if (!figure) return;
    const ceiling = toNumber(a.service_ceiling);
    if (!(ceiling > 0)) {
      figure.hidden = true;
      figure.replaceChildren();
      return;
    }
    const num = VH.details.data.formatNumber;
    const top = Math.max(MIN_TOP, ceiling * HEADROOM);
    figure.innerHTML = VH.html`
      <h3 class="spec-group-title">${i18n.t('details.altitude_title')}</h3>
      <div class="alt-plot">
        <div class="alt-axis" aria-hidden="true">${ticks(top).map((v) => VH.html`<span class="alt-tick" data-metres="${v}">${num(v, 0)}\u00a0m</span>`)}</div>
        <ul class="alt-marks">${[
          markHtml('everest', i18n.t('details.altitude_everest'), EVEREST, num),
          markHtml('airliner', i18n.t('details.altitude_airliner'), AIRLINER, num),
          markHtml('self', a.name, ceiling, num),
        ]}</ul>
      </div>
      <figcaption class="alt-caption">${altitudeSentence(ceiling, num)}</figcaption>`;
    // Hauteurs posées par le CSSOM : la CSP interdit l'attribut style.
    figure.querySelectorAll('[data-metres]').forEach((el) => {
      el.style.setProperty('--alt', (Number(el.dataset.metres) / top).toFixed(4));
    });
    figure.hidden = false;
  }

  VH.details.altitudeScale = { EVEREST, AIRLINER, ticks, altitudeSentence, render };

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = VH.details.altitudeScale;
  }
})();
