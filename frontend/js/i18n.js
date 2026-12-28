/**
 * i18n — Internationalization module for Vol d'Histoire
 * Supports: fr (default), en
 *
 * Usage in HTML:
 *   <span data-i18n="nav.home">Accueil</span>
 *   <input data-i18n-placeholder="hangar.search_placeholder" placeholder="Rechercher...">
 *   <meta data-i18n-content="meta.description" content="...">
 *
 * Usage in JS:
 *   i18n.t('details.no_armament')  → returns translated string
 *   i18n.t('hangar.results', { count: 5 }) → "5 avions trouvés" / "5 aircraft found"
 *   i18n.currentLang → 'fr' | 'en'
 */

 
const i18n = (() => {
  const SUPPORTED_LANGS = ['fr', 'en'];
  const DEFAULT_LANG = 'fr';
  const STORAGE_KEY = 'vol-histoire-lang';
  let translations = {};
  let currentLang = DEFAULT_LANG;
  let isLoaded = false;

  /** Detect initial language */
  function detectLang() {
    // 1) ?lang= query parameter (SEO: each language has its own URL)
    const urlLang = new URLSearchParams(window.location.search).get('lang');
    if (urlLang && SUPPORTED_LANGS.includes(urlLang)) {
      localStorage.setItem(STORAGE_KEY, urlLang);
      return urlLang;
    }
    // 2) localStorage
    const stored = localStorage.getItem(STORAGE_KEY);
    if (stored && SUPPORTED_LANGS.includes(stored)) return stored;
    // 3) Browser lang — mémorisée : auth.js lit localStorage pour ajouter
    // ?lang= aux appels /api. Sans cela, un premier visiteur anglophone
    // recevait les données en français (repli 'fr'), et conflicts.js
    // réécrivait en français le h1 que le serveur avait rendu en anglais.
    const browserLang = (navigator.language || '').slice(0, 2);
    if (SUPPORTED_LANGS.includes(browserLang)) {
      localStorage.setItem(STORAGE_KEY, browserLang);
      return browserLang;
    }
    // 4) Default
    return DEFAULT_LANG;
  }

  /**
   * Choix explicite de langue : le reporte dans l'URL (?lang=), pour que le
   * rechargement qui suit soit rendu par le serveur dans cette langue et que
   * l'adresse copiée garde la langue choisie.
   *
   * Le canonical et les hreflang ne sont JAMAIS modifiés côté client : le
   * serveur les fixe (canonical auto-référent par langue, hreflang
   * réciproques). Les réécrire faisait dépendre le signal canonique de la
   * langue du robot qui rend la page (SEO-002). Pour la même raison, une
   * langue simplement détectée (navigateur, choix mémorisé) ne touche pas
   * à l'URL.
   */
  function updateLangUrl(lang) {
    const url = new URL(window.location.href);
    url.searchParams.set('lang', lang);
    window.history.replaceState(window.history.state, '', url.toString());
  }

  /**
   * Résout quand le dictionnaire est chargé, ou après `timeoutMs`. Une page
   * rendue avant lui afficherait les clés (« hangar.results »).
   */
  function ready(timeoutMs = 3000) {
    if (isLoaded) return Promise.resolve();
    return new Promise((resolve) => {
      const timer = setTimeout(resolve, timeoutMs);
      window.addEventListener('i18nReady', () => { clearTimeout(timer); resolve(); }, { once: true });
    });
  }

  /** Load JSON translation file */
  async function loadTranslations(lang) {
    try {
      // Chemin de base : celui du script s'il est chargé seul, sinon la racine du site
      // (la page 404 est servie à n'importe quelle profondeur : « ./ » visait /details/locales/).
      const basePath = document.querySelector('script[src*="i18n.js"]')?.src.replace(/js\/i18n\.js.*$/, '') || '/';
      const url = `${basePath}locales/${lang}.json`;
      const res = await fetch(url);
      if (!res.ok) throw new Error(`HTTP ${res.status}`);
      return await res.json();
    } catch {
      // Échec silencieux du chargement i18n
      return {};
    }
  }

  /** Get nested key from object: "nav.home" → translations.nav.home */
  function getNestedValue(obj, key) {
    return key.split('.').reduce((o, k) => (o && o[k] !== undefined ? o[k] : null), obj);
  }

  /** Global interpolation variables available in all translations */
  const GLOBAL_PARAMS = { year: new Date().getFullYear() };

  /** Translate a key, with optional interpolation: {count}, {name}, etc. */
  function t(key, params = {}) {
    let value = getNestedValue(translations, key);
    if (value === null || value === undefined) return key; // fallback = key
    if (typeof value === 'string') {
      const merged = { ...GLOBAL_PARAMS, ...params };
      Object.entries(merged).forEach(([k, v]) => {
        value = value.replace(new RegExp(`\\{${k}\\}`, 'g'), v);
      });
    }
    return value;
  }

  /** Sanitize HTML — DOMPurify avec whitelist étendue pour supporter les
   *  blocs de contenu des pages légales (pages contrôlées 100% côté auteur,
   *  jamais d'input user injecté dedans). Les tags exécutables (script, style,
   *  iframe, object, embed, form, input) restent interdits. */
  // Les tableaux (inventaire des cookies de la politique de confidentialité)
  // sont autorisés : sans eux, DOMPurify retirait <table>, <tr>, <td>… et
  // l'inventaire s'affichait en un seul bloc de texte. <section> + tabindex +
  // aria-label rendent sa zone de défilement atteignable au clavier.
  const PURIFY_CONFIG = {
    ALLOWED_TAGS: [
      'a', 'strong', 'em', 'br', 'span', 'i', 'u', 'b',
      'p', 'ul', 'ol', 'li', 'h3', 'h4', 'h5', 'div', 'section', 'code',
      'table', 'caption', 'thead', 'tbody', 'tfoot', 'tr', 'th', 'td',
    ],
    ALLOWED_ATTR: ['href', 'class', 'target', 'rel', 'id', 'scope', 'colspan', 'rowspan', 'role', 'tabindex', 'aria-label'],
  };

  function sanitizeHtml(html) {
    if (typeof DOMPurify !== 'undefined') {
      return DOMPurify.sanitize(html, PURIFY_CONFIG);
    }
    // Fallback si DOMPurify n'est pas chargé : échapper tout le HTML
    const div = document.createElement('div');
    div.textContent = html;
    return div.innerHTML;
  }

  /** Apply translations to all data-i18n elements in the DOM */
  function applyToDOM(root = document) {
    // Text content
    root.querySelectorAll('[data-i18n]').forEach(el => {
      const key = el.getAttribute('data-i18n');
      const translated = t(key);
      if (translated !== key) {
        // Icône enfant conservée : <i class="fas …"> tant qu'icons.js ne l'a
        // pas encore convertie, <svg class="icon …"> ensuite (sans ce second
        // cas, les icônes des titres des pages légales étaient effacées).
        const icon = el.querySelector(':scope > i.fas, :scope > i.fab, :scope > i.far, :scope > svg.icon');
        // Texte déjà dans la langue voulue (rendu serveur) : aucune écriture.
        // Réécrire un nœud identique le faisait repeindre à l'exécution du
        // script, ce qui repoussait le LCP (titre de l'accueil, PERF-003).
        if (el.textContent.trim() === translated.trim()) return;
        if (icon) {
          el.textContent = '';
          el.appendChild(icon);
          el.append(' ' + translated);
        } else {
          el.textContent = translated;
        }
      }
    });

    // innerHTML (for content with embedded HTML like links)
    // Seules les balises sûres sont autorisées (a, strong, em, br, span, i, u, b)
    root.querySelectorAll('[data-i18n-html]').forEach(el => {
      const key = el.getAttribute('data-i18n-html');
      const translated = t(key);
      // trusted : sortie de DOMPurify, ou texte échappé par le repli de sanitizeHtml.
      if (translated !== key) el.innerHTML = VH.html`${VH.html.trusted(sanitizeHtml(translated))}`;
    });

    // Placeholders
    root.querySelectorAll('[data-i18n-placeholder]').forEach(el => {
      const key = el.getAttribute('data-i18n-placeholder');
      const translated = t(key);
      if (translated !== key) el.placeholder = translated;
    });

    // aria-label
    root.querySelectorAll('[data-i18n-aria]').forEach(el => {
      const key = el.getAttribute('data-i18n-aria');
      const translated = t(key);
      if (translated !== key) el.setAttribute('aria-label', translated);
    });

    // alt (texte d'une image)
    root.querySelectorAll('[data-i18n-alt]').forEach(el => {
      const key = el.getAttribute('data-i18n-alt');
      const translated = t(key);
      if (translated !== key) el.alt = translated;
    });

    // title (info-bulle)
    root.querySelectorAll('[data-i18n-title]').forEach(el => {
      const key = el.getAttribute('data-i18n-title');
      const translated = t(key);
      if (translated !== key) el.title = translated;
    });

    // <title>
    const titleKey = document.querySelector('title[data-i18n]');
    if (titleKey) {
      // Traduction absente (locales non chargées, hors ligne) : le titre du
      // serveur reste, plutôt que la clé brute « details.title ».
      const key = titleKey.getAttribute('data-i18n');
      const translated = t(key);
      if (translated !== key) document.title = translated;
    }

    // Update <html lang>
    document.documentElement.lang = currentLang;

    // Update lang toggle button
    const langBtn = document.getElementById('lang-toggle');
    if (langBtn) {
      langBtn.setAttribute('aria-label', currentLang === 'fr' ? 'Switch to English' : 'Passer en français');
    }

    // Marquer l'option active dans le dropdown
    document.querySelectorAll('.lang-option').forEach(opt => {
      opt.classList.toggle('active', opt.getAttribute('data-lang') === currentLang);
    });
  }

  /** Switch language */
  async function setLang(lang) {
    if (!SUPPORTED_LANGS.includes(lang)) return;
    const previous = currentLang;
    currentLang = lang;
    localStorage.setItem(STORAGE_KEY, lang);
    translations = await loadTranslations(lang);
    isLoaded = true;
    applyToDOM();
    updateLangUrl(lang);
    // Dispatch event so JS modules can react
    window.dispatchEvent(new CustomEvent('langChanged', { detail: { lang } }));
    // i18n BD : si la langue change effectivement et qu'on est sur une page
    // qui affiche du contenu DB (hangar, details, favorites, timeline, index),
    // on recharge pour refetch /api/* avec le bon ?lang=.
    // Les pages sans données DB (login, settings, legal) peuvent être exclues
    // pour éviter les reloads inutiles. /conflits, /constructeurs et
    // /armement rechargent aussi : leur contenu ou leur titre est écrit par le serveur dans la langue de l'URL.
    if (previous && previous !== lang) {
      const switchDur = playSwitch();
      const path = window.location.pathname;
      const needsReload = /^\/$|^\/(hangar|details|favorites|timeline|conflits|constructeurs|armement)/.test(path);
      if (needsReload) {
        // Délai : l'event langChanged est traité, le localStorage écrit, et
        // le bouton a le temps de montrer le changement (globe qui tourne,
        // code qui se remplace) avant que la page ne se recharge.
        setTimeout(() => window.location.reload(), Math.max(100, switchDur));
      }
    }
  }

  /**
   * Retour visuel du changement de langue sur le bouton : la pièce-drapeau
   * se retourne d'elle-même (elle suit <html lang>), un anneau confirme
   * (.is-switching). Renvoie la durée du retournement en ms, lue sur le CSS
   * calculé (jamais recopiée ici) ; 0 si le bouton est absent.
   */
  function playSwitch() {
    const btn = document.getElementById('lang-toggle');
    if (!btn) return 0;
    btn.classList.remove('is-switching');
    void btn.offsetWidth; // reflow : l'anneau repart de zéro
    btn.classList.add('is-switching');
    btn.addEventListener('animationend', () => btn.classList.remove('is-switching'), { once: true });
    const coin = btn.querySelector('.lang-coin');
    const durations = coin ? window.getComputedStyle(coin).transitionDuration.split(',') : [];
    const ms = Math.max(0, ...durations.map((d) => parseFloat(d) * 1000).filter(Number.isFinite));
    return ms;
  }

  /**
   * Pastille de survol de la liste : une seule, qui glisse vers l'option
   * visée (pointeur ou clavier). Position posée en CSSOM — la CSP interdit
   * l'attribut style, pas element.style.setProperty.
   */
  function placeHighlight(option) {
    const list = document.getElementById('lang-dropdown');
    if (!list || !option || !list.contains(option)) return;
    // Mesure de mise en page (offsetTop du li), pas getBoundingClientRect :
    // à l'ouverture, les options sont encore décalées par leur translate
    // d'entrée, et la pastille se posait une ligne trop bas.
    const row = option.closest('li') || option;
    list.style.setProperty('--lang-hl-y', row.offsetTop + 'px');
    list.style.setProperty('--lang-hl-h', row.offsetHeight + 'px');
    list.style.setProperty('--lang-hl-o', '1');
  }

  function highlightActive() {
    placeHighlight(document.querySelector('.lang-option.active'));
  }

  /** Initialize — call once on DOMContentLoaded */
  async function init() {
    currentLang = detectLang();
    translations = await loadTranslations(currentLang);
    isLoaded = true;
    applyToDOM();
    // Les modules qui ont posé des libellés avant le chargement (clés brutes)
    // peuvent les rafraîchir (ex. VH.confirmAction).
    window.dispatchEvent(new CustomEvent('i18nReady', { detail: { lang: currentLang } }));

    // Bind lang toggle button + dropdown
    document.addEventListener('click', (e) => {
      const btn = e.target.closest('#lang-toggle');
      const option = e.target.closest('.lang-option');
      const langSwitch = document.querySelector('.lang-switch');

      if (btn) {
        e.preventDefault();
        const isOpen = langSwitch && langSwitch.classList.toggle('open');
        btn.classList.toggle('open', !!isOpen);
        btn.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
        if (isOpen) highlightActive();
        return;
      }

      if (option) {
        e.preventDefault();
        const lang = option.getAttribute('data-lang');
        if (lang) setLang(lang);
        if (langSwitch) langSwitch.classList.remove('open');
        const toggle = document.getElementById('lang-toggle');
        if (toggle) { toggle.classList.remove('open'); toggle.setAttribute('aria-expanded', 'false'); }
        return;
      }

      // Clic en dehors — fermer le dropdown
      if (langSwitch && langSwitch.classList.contains('open') && !e.target.closest('.lang-switch')) {
        langSwitch.classList.remove('open');
        const toggle = document.getElementById('lang-toggle');
        if (toggle) { toggle.classList.remove('open'); toggle.setAttribute('aria-expanded', 'false'); }
      }
    });

    // La pastille suit le pointeur et le focus clavier ; elle revient sur la
    // langue courante quand le pointeur quitte la liste.
    const follow = (e) => {
      const option = e.target.closest && e.target.closest('.lang-option');
      if (option) placeHighlight(option);
    };
    document.addEventListener('pointerover', follow);
    document.addEventListener('focusin', follow);
    document.addEventListener('pointerout', (e) => {
      const list = document.getElementById('lang-dropdown');
      if (list && list.contains(e.target) && !list.contains(e.relatedTarget)) highlightActive();
    });
  }

  // Auto-init
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }

  // Public API
  return {
    t,
    setLang,
    applyToDOM,
    ready,
    get currentLang() { return currentLang; },
    get isLoaded() { return isLoaded; },
    SUPPORTED_LANGS
  };
})();

// Expose globalement : `const` top-level dans un script classique ne crée pas
// window.i18n, alors que plusieurs modules (timeline.js, shared/card.js) testent
// `window.i18n` comme garde avant usage. Sans cette ligne, le garde échoue
// toujours et les fonctions tombent sur leur fallback FR.
window.i18n = i18n;

// Export conditionnel pour les tests unitaires (Node.js / jsdom)
if (typeof module !== 'undefined' && module.exports) {
  module.exports = i18n;
}
