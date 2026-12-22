/* Radar des capacités de la fiche : SVG pur et légende chiffrée. Axes, notes
 * et géométrie : shared/capability-profile.js (communs au comparateur). */
(function () {
  window.VH = window.VH || {};
  window.VH.details = window.VH.details || {};

  function render(state, armament, tech, missions) {
    const chartEl = document.getElementById('radar-chart');
    const legendEl = document.getElementById('radar-legend');
    const a = state.aircraftData;
    if (!chartEl || !legendEl || !a) return;

    const profile = VH.shared.capabilityProfile;
    const values = profile.scores(a, { armament, tech, missions });
    // Valeur inconnue : aucun point, le contour passe par le centre.
    const dataDots = values.map((v, i) => {
      if (v == null) return '';
      const [x, y] = profile.point(i, v);
      return VH.html`<circle cx="${x}" cy="${y}" r="4.5" fill="#C8A96E" stroke="#0D0D0D" stroke-width="2" />`;
    });

    chartEl.innerHTML = VH.html`
      <svg viewBox="0 0 300 300" xmlns="http://www.w3.org/2000/svg" class="radar-svg" aria-hidden="true" focusable="false">
        <defs>
          <radialGradient id="radarFill_${state.aircraftId}" cx="50%" cy="50%" r="50%">
            <stop offset="0%" stop-color="rgba(200,169,110,0.3)" />
            <stop offset="100%" stop-color="rgba(200,169,110,0.04)" />
          </radialGradient>
        </defs>
        ${profile.gridHtml()}
        <polygon class="radar-polygon" points="${profile.polygonPoints(values)}"
          fill="url(#radarFill_${state.aircraftId})"
          stroke="#C8A96E" stroke-width="2" stroke-linejoin="round" stroke-opacity="0.85" />
        ${dataDots}
        ${profile.labelsHtml()}
      </svg>
    `;

    // Valeurs brutes (km/h, nombre d'armes…) : déjà dans les chiffres clés,
    // la fiche technique et les capacités. Ici, seulement le profil.
    legendEl.innerHTML = VH.html`${profile.AXES.map((axis, i) => VH.html`
      <div class="radar-stat">
        <div class="radar-stat-head">
          <div class="radar-stat-icon"><i class="fas fa-${axis.icon}"></i></div>
          <span class="radar-stat-label">${profile.axisLabel(axis)}</span>
          <span class="radar-stat-pct">${profile.percent(values[i])}</span>
        </div>
        <div class="radar-bar">
          <div class="radar-bar-fill" data-target="${(values[i] || 0).toFixed(1)}"></div>
        </div>
      </div>
    `)}`;

    requestAnimationFrame(() => {
      requestAnimationFrame(() => {
        legendEl.querySelectorAll('.radar-bar-fill').forEach(bar => {
          bar.style.width = bar.dataset.target + '%';
        });
      });
    });
  }

  VH.details.radar = { render };
})();
