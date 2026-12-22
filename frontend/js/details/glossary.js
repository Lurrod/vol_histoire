/* Glossaire du récit : à sa première apparition, un terme technique
 * (post-combustion, supercroisière, aile delta…) est souligné ; sa définition
 * s'ouvre au survol, au toucher ou au clavier (Entrée, Espace).
 *
 * Définitions : /locales/glossary.<langue>.json, chargées avec la fiche. Le
 * texte servi n'est pas modifié : on entoure seulement des mots déjà là, donc
 * rien ne bouge à l'écran, et sans le fichier le récit reste ordinaire. */
(function () {
  window.VH = window.VH || {};
  window.VH.details = window.VH.details || {};

  const SKIP = 'h3, h4, a, button, code, .gloss';
  const HOVER_OPEN_MS = 120; // un passage rapide de la souris n'ouvre rien
  const HOVER_CLOSE_MS = 200; // le temps d'aller du mot à la définition
  const GAP = 8;
  const EDGE = 12;

  const cache = {};
  let run = 0;
  let pop = null;
  let current = null; // terme dont la définition est ouverte
  let pinned = false; // ouverte par un clic : la souris ne la referme pas
  let timer = null;
  let cancelExit = null;

  /* Apostrophe et espaces insécables du récit ramenées à celles du
   * glossaire, caractère pour caractère : les positions restent justes. */
  function normalize(text) {
    return text.replace(/\u2019/g, '\'').replace(/[\u00a0\u202f]/g, ' ').toLowerCase();
  }

  function load(lang) {
    if (!cache[lang]) {
      cache[lang] = fetch(`/locales/glossary.${lang}.json`)
        .then((r) => {
          if (!r.ok) throw new Error(`HTTP ${r.status}`);
          return r.json();
        })
        .then(compile)
        .catch(() => {
          delete cache[lang]; // nouvel essai à la prochaine fiche rendue
          return null;
        });
    }
    return cache[lang];
  }

  /** Expression unique, variantes les plus longues d'abord. */
  function compile(entries) {
    const byVariant = new Map();
    entries.forEach((entry) => entry.match.forEach((variant) => byVariant.set(variant, entry)));
    const variants = [...byVariant.keys()].sort((a, b) => b.length - a.length)
      .map((v) => v.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'));
    const re = new RegExp(`(?<![\\p{L}\\p{N}-])(?:${variants.join('|')})(?![\\p{L}\\p{N}-])`, 'gu');
    return { byVariant, re };
  }

  function wrap(node, start, length, entry) {
    const target = node.splitText(start);
    const rest = target.splitText(length);
    const span = document.createElement('span');
    span.className = 'gloss';
    span.setAttribute('role', 'button');
    span.tabIndex = 0;
    span.setAttribute('aria-expanded', 'false');
    target.replaceWith(span);
    span.append(target);
    span.glossEntry = entry;
    return rest;
  }

  /** Souligne la première apparition de chaque terme dans `root`. */
  function annotate(root, { byVariant, re }) {
    const seen = new Set();
    const walker = document.createTreeWalker(root, window.NodeFilter.SHOW_TEXT, {
      acceptNode: (n) => (n.parentElement.closest(SKIP) ? window.NodeFilter.FILTER_REJECT : window.NodeFilter.FILTER_ACCEPT),
    });
    const nodes = [];
    while (walker.nextNode()) nodes.push(walker.currentNode);
    nodes.forEach((first) => {
      let node = first;
      let offset = 0;
      for (const m of normalize(first.data).matchAll(re)) {
        const entry = byVariant.get(m[0]);
        if (seen.has(entry.id)) continue;
        seen.add(entry.id);
        node = wrap(node, m.index - offset, m[0].length, entry);
        offset = m.index + m[0].length;
      }
    });
    return seen.size;
  }

  /* ---------- Définition ---------- */

  function ensurePopover() {
    if (pop) return pop;
    pop = document.createElement('div');
    pop.className = 'gloss-pop';
    pop.id = 'gloss-pop';
    pop.setAttribute('role', 'status'); // lue à l'ouverture sans déplacer le focus
    if (typeof pop.showPopover === 'function') pop.setAttribute('popover', 'manual');
    else pop.hidden = true;
    pop.append(document.createElement('strong'), document.createElement('p'));
    pop.addEventListener('pointerenter', () => clearTimeout(timer));
    pop.addEventListener('pointerleave', scheduleClose);
    document.body.append(pop);
    return pop;
  }

  /* Sous le mot, au-dessus s'il n'y a pas la place ; jamais hors de l'écran. */
  function place(term) {
    const r = term.getClientRects()[0] || term.getBoundingClientRect();
    const { offsetWidth: w, offsetHeight: h } = pop;
    const below = r.bottom + GAP;
    const top = below + h > window.innerHeight - EDGE && r.top - GAP - h > 0 ? r.top - GAP - h : below;
    const left = Math.min(Math.max(EDGE, r.left), document.documentElement.clientWidth - w - EDGE);
    pop.style.top = `${Math.round(top)}px`;
    pop.style.left = `${Math.round(Math.max(EDGE, left))}px`;
  }

  function show(term, pin) {
    clearTimeout(timer);
    if (current === term) {
      pinned = pinned || pin;
      return;
    }
    if (cancelExit) { cancelExit(); cancelExit = null; }
    ensurePopover();
    if (current) current.setAttribute('aria-expanded', 'false');
    current = term;
    pinned = pin;
    term.setAttribute('aria-expanded', 'true');
    if (pop.hidden) pop.hidden = false;
    if (pop.hasAttribute('popover') && !pop.matches(':popover-open')) pop.showPopover();
    pop.querySelector('strong').textContent = term.glossEntry.term;
    pop.querySelector('p').textContent = term.glossEntry.definition;
    place(term);
  }

  function hide() {
    clearTimeout(timer);
    if (!current) return;
    current.setAttribute('aria-expanded', 'false');
    current = null;
    pinned = false;
    let finished = false;
    const cancel = VH.motion.exit(pop, () => {
      finished = true;
      cancelExit = null;
      if (pop.hasAttribute('popover')) pop.hidePopover();
      else pop.hidden = true;
    }, { className: 'is-closing' });
    if (!finished) cancelExit = cancel;
  }

  function scheduleClose() {
    clearTimeout(timer);
    if (!pinned) timer = setTimeout(hide, HOVER_CLOSE_MS);
  }

  function toggle(term) {
    if (current === term && pinned) hide();
    else show(term, true);
  }

  const termOf = (e) => (e.target.closest ? e.target.closest('.gloss') : null);

  /* Écouteurs posés une fois sur le conteneur du récit : ils survivent à sa
   * réécriture (changement de langue). */
  const bound = new WeakSet();
  function bind(root) {
    if (bound.has(root)) return;
    bound.add(root);
    root.addEventListener('pointerover', (e) => {
      const term = termOf(e);
      if (!term || e.pointerType !== 'mouse') return;
      clearTimeout(timer);
      timer = setTimeout(() => show(term, false), HOVER_OPEN_MS);
    });
    root.addEventListener('pointerout', (e) => {
      if (termOf(e) && e.pointerType === 'mouse') scheduleClose();
    });
    root.addEventListener('click', (e) => {
      const term = termOf(e);
      if (term) toggle(term);
    });
    root.addEventListener('keydown', (e) => {
      const term = termOf(e);
      if (!term || (e.key !== 'Enter' && e.key !== ' ')) return;
      e.preventDefault(); // Espace ferait défiler la page
      toggle(term);
    });
    root.addEventListener('focusout', (e) => { if (termOf(e) === current) hide(); });
    document.addEventListener('keydown', (e) => { if (e.key === 'Escape') hide(); });
    document.addEventListener('pointerdown', (e) => {
      if (current && !termOf(e) && !pop.contains(e.target)) hide();
    });
    window.addEventListener('scroll', hide, { passive: true });
    window.addEventListener('resize', hide);
  }

  /** Souligne les termes du récit affiché, dans la langue du site. */
  async function apply(root) {
    if (!root) return 0;
    hide();
    const mine = ++run;
    const glossary = await load(i18n.currentLang === 'en' ? 'en' : 'fr');
    if (!glossary || mine !== run) return 0; // récit réécrit entre-temps
    bind(root);
    return annotate(root, glossary);
  }

  VH.details.glossary = { apply, annotate, compile, hide };

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = VH.details.glossary;
  }
})();
