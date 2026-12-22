/* Frise — bandes de conflits, en bas de la piste.
 *
 * Une bande par conflit (lien vers sa page), de la colonne de sa première
 * année à celle de sa dernière (un conflit en cours court jusqu'à l'année en
 * cours). Les colonnes n'ont pas toutes la même largeur (une année chargée
 * s'élargit) : les positions se lisent donc sur la mise en page, en pixels,
 * et chaque bande prend le premier couloir libre. Quand la frise passe à la
 * verticale (petits écrans), la liste est masquée par la feuille de style et
 * les conflits sont listés dans le panneau de chaque décennie. */
(function () {
  window.VH = window.VH || {};
  window.VH.timeline = window.VH.timeline || {};

  // Écart minimal entre deux bandes d'un même couloir (px).
  const LANE_GAP = 12;
  // En deçà de cette largeur, le nom n'est pas écrit dans la bande (px).
  const TIGHT_WIDTH = 72;

  let current = [];

  function util() { return VH.timeline.util; }

  /* Couloirs : chaque élément { left, right } reçoit le premier couloir dont
   * la dernière bande se termine avant lui. Renvoie [{ ...item, lane }] et le
   * nombre de couloirs. */
  function packLanes(items, gap = LANE_GAP) {
    const ends = [];
    const placed = items
      .slice()
      .sort((a, b) => a.left - b.left || b.right - a.right)
      .map(item => {
        let lane = ends.findIndex(end => end + gap <= item.left);
        if (lane === -1) { lane = ends.length; ends.push(0); }
        ends[lane] = item.right;
        return { ...item, lane };
      });
    return { placed, lanes: ends.length };
  }

  /* Colonne de la première année ≥ `year` (ou de la dernière ≤ `year` quand
   * `last` est vrai). */
  function column(columns, year, last) {
    if (last) {
      for (let i = columns.length - 1; i >= 0; i--) if (columns[i].year <= year) return columns[i];
      return null;
    }
    return columns.find(c => c.year >= year) || null;
  }

  /* Positions des colonnes d'année, relatives à la piste. */
  function readColumns(track) {
    const origin = track.getBoundingClientRect().left;
    return Array.from(track.querySelectorAll('.tl-year')).map(li => {
      const r = li.getBoundingClientRect();
      return { year: Number(li.dataset.year), left: r.left - origin, right: r.right - origin };
    });
  }

  /* Étendue en pixels de chaque conflit ; ceux qui tombent hors de la frise
   * (ou sans date de début) sont écartés. */
  function spans(wars, columns, endYear) {
    return wars.map(war => {
      if (!Number.isFinite(war.start_year)) return null;
      const to = Number.isFinite(war.end_year) ? war.end_year : endYear;
      const first = column(columns, war.start_year, false);
      const last = column(columns, to, true);
      if (!first || !last || last.right <= first.left) return null;
      return { war, left: first.left, right: last.right };
    }).filter(Boolean);
  }

  function renderItem(item) {
    const w = item.war;
    const name = util().localName(w);
    const a = util().el('a', 'tl-war-link');
    a.href = `/conflits/${encodeURIComponent(w.slug)}`;
    a.title = `${name} · ${VH.timeline.render.warYears(w)}`;
    a.append(util().el('span', 'tl-war-name', name));
    const li = util().el('li', 'tl-war');
    li.append(a);
    return li;
  }

  /* Pose les bandes ; sans effet quand la liste est masquée (frise verticale).
   * `columns` : positions déjà lues par frise.measure() (relues sinon). */
  function place(columns) {
    const track = document.getElementById('tl-chapters');
    const list = document.getElementById('tl-wars');
    if (!track || !list) return;
    if (window.getComputedStyle(list).display === 'none') {
      list.replaceChildren();
      return;
    }
    const { placed, lanes } = packLanes(spans(current, columns || readColumns(track), util().currentYear()));
    list.replaceChildren(...placed.map(renderItem));
    Array.from(list.children).forEach((li, i) => {
      const p = placed[i];
      li.style.setProperty('--x', `${Math.round(p.left)}px`);
      li.style.setProperty('--w', `${Math.round(p.right - p.left)}px`);
      li.style.setProperty('--lane', String(p.lane));
      li.classList.toggle('is-tight', p.right - p.left < TIGHT_WIDTH);
      li.classList.toggle('is-ongoing', !Number.isFinite(p.war.end_year));
    });
    track.style.setProperty('--lanes', String(lanes));
  }

  /* Conflits à afficher. L'orchestrateur (timeline.js) les replace quand la
   * piste change de taille (polices chargées, fenêtre redimensionnée). */
  function setWars(wars) {
    current = Array.isArray(wars) ? wars : [];
  }

  function _reset() { current = []; }

  const api = { LANE_GAP, TIGHT_WIDTH, packLanes, column, readColumns, spans, place, setWars, _reset };
  window.VH.timeline.conflicts = api;

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = api;
  }
})();
