/* Profil de capacités : cinq axes notés sur 100 et leur géométrie en étoile.
 * Source unique du radar de la fiche (details/radar.js) et des profils
 * superposés du comparateur (shared/compare-view.js) : un même appareil a le
 * même profil des deux côtés. */
(function () {
  window.VH = window.VH || {};
  window.VH.shared = window.VH.shared || {};

  /* Chaque axe est rapporté à une référence fixe : SR-71 pour la vitesse,
   * les plus longues distances et les listes les plus fournies ailleurs
   * (armement : 95 % des appareils armés portent 20 armes ou moins). */
  const AXES = Object.freeze([
    { labelKey: 'details.radar_speed', icon: 'gauge-high', fallback: 'Vitesse', ref: 3529, read: (a) => a.max_speed },
    { labelKey: 'details.radar_range', icon: 'route', fallback: 'Portée', ref: 15000, read: (a) => a.max_range },
    { labelKey: 'details.radar_armament', icon: 'crosshairs', fallback: 'Armement', ref: 20, read: (a, lists) => lists.armament },
    { labelKey: 'details.radar_versatility', icon: 'bullseye', fallback: 'Polyvalence', ref: 8, read: (a, lists) => lists.missions },
    { labelKey: 'details.radar_technology', icon: 'microchip', fallback: 'Technologie', ref: 8, read: (a, lists) => lists.tech },
  ]);

  const CENTER = 150;
  const RADIUS = 95;
  const LABEL_RADIUS = 118;
  const LEVELS = [20, 40, 60, 80, 100];
  const ANCHORS = ['middle', 'start', 'start', 'end', 'end'];
  const LABEL_DY = [-6, 4, 4, 4, 4];

  const ANGLES = AXES.map((_, i) => -Math.PI / 2 + (i * 2 * Math.PI) / AXES.length);

  /**
   * Notes d'un appareil, dans l'ordre des axes ; null si la valeur est inconnue
   * (portée non documentée) : ce n'est pas un zéro.
   * @param {object} a fiche (/api/airplanes/:id)
   * @param {{ armament?: Array, missions?: Array, tech?: Array }} lists
   */
  function scores(a, lists) {
    const counts = {
      armament: (lists.armament || []).length,
      missions: (lists.missions || []).length,
      tech: (lists.tech || []).length,
    };
    return AXES.map((axis) => {
      const raw = axis.read(a, counts);
      if (raw == null || raw === '' || Number.isNaN(Number(raw))) return null;
      return Math.min((Number(raw) / axis.ref) * 100, 100);
    });
  }

  function point(i, value, radius = RADIUS) {
    return [
      +(CENTER + (value / 100) * radius * Math.cos(ANGLES[i])).toFixed(2),
      +(CENTER + (value / 100) * radius * Math.sin(ANGLES[i])).toFixed(2),
    ];
  }

  const polygonPoints = (values) => values.map((v, i) => point(i, v).join(',')).join(' ');

  /** Toile de fond : cinq niveaux, cinq axes, cinq libellés. */
  function gridHtml() {
    const rings = LEVELS.map((level, gi) => {
      const outer = level === 100;
      const fill = gi % 2 === 0 && !outer ? 'rgba(200,169,110,0.02)' : 'none';
      const stroke = outer ? 'rgba(200,169,110,0.25)' : 'rgba(255,255,255,0.07)';
      return VH.html`<polygon points="${polygonPoints(AXES.map(() => level))}" fill="${fill}" stroke="${stroke}" stroke-width="${outer ? 1.5 : 1}" />`;
    });
    const spokes = AXES.map((_, i) => {
      const [x2, y2] = point(i, 100);
      return VH.html`<line x1="${CENTER}" y1="${CENTER}" x2="${x2}" y2="${y2}" stroke="rgba(255,255,255,0.12)" stroke-width="1" />`;
    });
    return VH.html`${rings}${spokes}`;
  }

  function labelsHtml() {
    return AXES.map((axis, i) => {
      const [x, y] = point(i, 100, LABEL_RADIUS);
      return VH.html`<text x="${x}" y="${+(y + LABEL_DY[i]).toFixed(2)}" text-anchor="${ANCHORS[i]}" dominant-baseline="middle" fill="rgba(255,255,255,0.6)" font-size="11" font-family="DM Sans, sans-serif" font-weight="600" letter-spacing="0.05em">${axisLabel(axis).toUpperCase()}</text>`;
    });
  }

  /** Libellé traduit de l'axe (repli français sans traductions). */
  function axisLabel(axis) {
    const label = window.i18n && typeof i18n.t === 'function' ? i18n.t(axis.labelKey) : axis.labelKey;
    return label === axis.labelKey ? axis.fallback : label;
  }

  /** « 66 % » en français, « 66% » en anglais ; tiret si la note est inconnue. */
  function percent(score) {
    if (score == null) return '—';
    return `${Math.round(score)}${window.i18n && i18n.currentLang === 'en' ? '' : '\u00a0'}%`;
  }

  window.VH.shared.capabilityProfile = { AXES, scores, point, polygonPoints, gridHtml, labelsHtml, axisLabel, percent };

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = window.VH.shared.capabilityProfile;
  }
})();
