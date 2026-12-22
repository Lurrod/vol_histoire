/* Vol d'Histoire — Frise « Le Journal de Bord »
   Une piste horizontale de 1945 à aujourd'hui : chaque décennie s'ouvre sur
   son récit, puis une colonne par année (événements au-dessus de l'axe,
   repère de l'année, appareils marquants dessous), les conflits en bandes
   sous l'axe. Un clic sur une année ouvre son tiroir (tous ses appareils).
   Sur téléphone, tablette en portrait ou écran très bas, la frise passe à la verticale.
   Données : GET /api/timeline (cache Redis 30 min). Le serveur rend déjà la
   piste ; ce script la garde et lui ajoute bandes de conflits, mini-carte,
   filtres et tiroir. Il ne la redessine que filtrée ou dans une autre langue.

   Orchestrateur : les modules VH.timeline.* (util, era, data, frise,
   minimap, render, lens, conflicts, sheet, keyboard) sont concaténés avant ce
   fichier dans timeline.min.js (scripts/build-js.js).
*/
document.addEventListener('DOMContentLoaded', async () => {
  await auth.init();

  const T = VH.timeline;
  const hideLoading = () => document.getElementById('tl-loading')?.classList.add('gone');

  function setCounter(id, value) {
    const el = document.getElementById(id);
    if (el && window.VH.rollingNumber) VH.rollingNumber.set(el, value);
    else if (el) el.textContent = String(value);
  }

  /* Mesure la piste et reporte les positions (mini-carte, conflits). Toutes
   * les lectures d'abord, les écritures ensuite : chaque lecture faite après
   * une écriture obligeait le navigateur à recalculer la page (PERF-002). */
  function layout() {
    const positions = T.frise.measure();
    T.frise.update();
    T.conflicts.place(positions.years);
    T.minimap.place(positions);
  }

  T.minimap.syncBarTop();

  try {
    // La frise ne se rend pas avant la langue : sinon i18n.t renvoie les
    // clés (« timeline.chapter_label · 01 »).
    const [{ decades, wars }] = await Promise.all([T.data.loadTimeline(), T.util.whenI18nReady()]);

    if (!decades.length) {
      T.render.renderMessage(T.util.t('timeline.no_aircraft', '—'));
      hideLoading();
      return;
    }

    const options = T.data.lensOptions(decades, T.util.currentLang());
    let lens = T.data.readLens(window.location.search, options);

    const draw = () => {
      const view = T.data.applyLens(decades, wars, lens);
      T.render.renderChapters(view.decades, view.wars, lens);
      T.minimap.render(decades);
      T.conflicts.setWars(view.wars);
      T.sheet.update(view.decades, view.wars, lens);
      layout();
      T.lens.announce(lens, T.data.countTotals(view.decades).aircraft);
    };

    // Changement de filtre : les appareils restés visibles glissent vers
    // leur nouvelle place, les autres s'effacent (VH.viewMorph).
    lens = T.lens.init(options, lens, next => {
      lens = next;
      if (VH.viewMorph) VH.viewMorph.swap({ root: document.getElementById('tl-chapters'), update: draw });
      else draw();
    });

    T.frise.init(({ here, start, size }) => {
      T.minimap.setWindow(start, size);
      if (here) T.minimap.setYear(here.year, here.decade);
    });
    draw();

    const totals = T.data.countTotals(decades, wars);
    setCounter('tl-stat-events', totals.events);
    setCounter('tl-stat-aircraft', totals.aircraft);
    setCounter('tl-stat-wars', totals.wars);

    T.keyboard.initKeyboard();

    // Re-rendu sur changement de langue — textes d'ère et d'événements
    // proviennent d'i18n.
    window.addEventListener('langChanged', draw);

    // Lien direct suivi depuis la page même (/timeline#1962) : le navigateur
    // ne recharge pas, la piste se déplace.
    window.addEventListener('hashchange', () => T.minimap.jumpToHash(window.location.hash));

    // Piste qui change de taille (polices chargées, fenêtre redimensionnée,
    // passage vertical / horizontal) : positions relues une fois par image.
    let frame = 0;
    const relayout = () => {
      cancelAnimationFrame(frame);
      frame = requestAnimationFrame(layout);
    };
    window.addEventListener('resize', relayout);
    const track = document.getElementById('tl-chapters');
    if (track && typeof ResizeObserver === 'function') new ResizeObserver(relayout).observe(track);

    requestAnimationFrame(() => {
      T.minimap.jumpToHash(window.location.hash);
      hideLoading();
    });

  } catch {
    hideLoading();
    // Le serveur a déjà écrit la piste : on la garde, le toast suffit.
    if (!document.querySelector('#tl-chapters .tl-chapter--ssr')) {
      T.render.renderMessage(T.util.t('common.loading_error', 'Erreur de chargement.'));
    }
    if (typeof showToast === 'function') {
      showToast(T.util.t('common.loading_error', 'Erreur de chargement.'), 'error');
    }
  }
});
