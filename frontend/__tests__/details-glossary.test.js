/**
 * Glossaire du récit (js/details/glossary.js) et ses définitions
 * (locales/glossary.<langue>.json).
 */
const { loadMotion } = require('./helpers/motion-env');
const DATA = { fr: require('../locales/glossary.fr.json'), en: require('../locales/glossary.en.json') };

let glossary;
const $$ = (sel) => [...document.querySelectorAll(sel)];
const flush = async () => { for (let i = 0; i < 8; i++) await Promise.resolve(); };
const root = () => document.getElementById('desc');
const pop = () => document.querySelector('.gloss-pop');

function boot(html, lang = 'fr') {
  jest.resetModules();
  document.body.innerHTML = `<div id="desc">${html}</div><button id="other">x</button>`;
  global.i18n = { currentLang: lang, t: (k) => k };
  global.fetch = jest.fn((url) => Promise.resolve({ ok: true, json: () => Promise.resolve(DATA[url.match(/glossary\.(\w+)/)[1]]) }));
  window.VH = {};
  loadMotion(['.gloss-pop.is-closing']);
  glossary = require('../js/details/glossary');
  return glossary.apply(root());
}

/** Événement pointeur : jsdom n'a pas de PointerEvent avec pointerType. */
function pointer(el, type, pointerType = 'mouse') {
  const e = new window.MouseEvent(type, { bubbles: true });
  Object.defineProperty(e, 'pointerType', { value: pointerType });
  el.dispatchEvent(e);
}
const key = (el, k) => {
  const e = new window.KeyboardEvent('keydown', { key: k, bubbles: true, cancelable: true });
  el.dispatchEvent(e);
  return e;
};

afterEach(() => { jest.useRealTimers(); delete global.fetch; });

describe('définitions', () => {
  test('mêmes termes en français et en anglais, complets et sans doublon', () => {
    expect(DATA.fr.map((e) => e.id)).toEqual(DATA.en.map((e) => e.id));
    Object.values(DATA).forEach((entries) => {
      expect(entries.length).toBeGreaterThan(40);
      const variants = entries.flatMap((e) => e.match);
      expect(new Set(variants).size).toBe(variants.length);
      entries.forEach((e) => {
        expect(e.term && e.definition.length > 20).toBe(true);
        // Le récit est comparé en minuscules, apostrophes droites.
        e.match.forEach((v) => expect(v).toBe(v.toLowerCase().replace(/\u2019/g, '\'').replace(/[\u00a0\u202f]/g, ' ')));
      });
    });
  });
});

describe('soulignement', () => {
  test('première apparition seulement, texte inchangé, titres et liens épargnés', async () => {
    const html = '<h3>Aile delta</h3><p>Une <a href="/x">aile delta</a>, puis l’Aile delta et encore une aile delta.</p>';
    await boot(html);
    expect($$('.gloss').map((e) => e.textContent)).toEqual(['Aile delta']);
    const span = document.querySelector('.gloss');
    expect(span.closest('p')).not.toBeNull();
    span.replaceWith(...span.childNodes);
    expect(root().innerHTML).toBe(html);
  });

  test('plusieurs termes dans un même paragraphe, accents et mots voisins respectés', async () => {
    await boot('<p>Sa post-combustion et son aile delta ; une aile deltaplane non.</p>');
    expect($$('.gloss').map((e) => e.textContent)).toEqual(['post-combustion', 'aile delta']);
    expect(root().textContent).toBe('Sa post-combustion et son aile delta ; une aile deltaplane non.');
  });

  test('anglais : le fichier anglais est chargé', async () => {
    await boot('<p>A delta wing.</p>', 'en');
    expect(fetch).toHaveBeenCalledWith('/locales/glossary.en.json');
    expect($$('.gloss')).toHaveLength(1);
  });

  test('fichier absent : récit ordinaire, nouvel essai ensuite', async () => {
    await boot('<p>Rien.</p>');
    global.i18n.currentLang = 'en';
    global.fetch = jest.fn(() => Promise.resolve({ ok: false, status: 503 }));
    root().innerHTML = '<p>A delta wing.</p>';
    expect(await glossary.apply(root())).toBe(0);
    expect(await glossary.apply(root())).toBe(0);
    expect(fetch).toHaveBeenCalledTimes(2);
    expect(await glossary.apply(null)).toBe(0);
  });
});

describe('définition', () => {
  const open = () => $$('.gloss')[0].getAttribute('aria-expanded') === 'true' && !pop().hidden;

  test('clic : s’ouvre, puis se referme', async () => {
    jest.useFakeTimers();
    await boot('<p>Une aile delta.</p>');
    const term = document.querySelector('.gloss');
    term.click();
    expect(open()).toBe(true);
    expect(pop().querySelector('p').textContent).toBe(DATA.fr.find((e) => e.match.includes('aile delta')).definition);
    term.click();
    jest.advanceTimersByTime(1000);
    expect(open()).toBe(false);
    expect(pop().hidden).toBe(true);
  });

  test('clavier : Entrée et Espace ouvrent sans faire défiler, Échap ferme', async () => {
    await boot('<p>Une aile delta.</p>');
    const term = document.querySelector('.gloss');
    expect(term.tabIndex).toBe(0);
    expect(key(term, ' ').defaultPrevented).toBe(true);
    expect(term.getAttribute('aria-expanded')).toBe('true');
    key(document, 'Escape');
    expect(term.getAttribute('aria-expanded')).toBe('false');
    key(term, 'a');
    expect(term.getAttribute('aria-expanded')).toBe('false');
  });

  test('survol : ouvre après un temps d’arrêt, reste sur la définition, ferme en sortant', async () => {
    jest.useFakeTimers();
    await boot('<p>Une aile delta.</p>');
    const term = document.querySelector('.gloss');
    pointer(term, 'pointerover');
    expect(term.getAttribute('aria-expanded')).toBe('false');
    jest.advanceTimersByTime(150);
    expect(open()).toBe(true);
    pointer(term, 'pointerout');
    pointer(pop(), 'pointerenter');
    jest.advanceTimersByTime(500);
    expect(open()).toBe(true);
    pointer(pop(), 'pointerleave');
    jest.advanceTimersByTime(1000);
    expect(term.getAttribute('aria-expanded')).toBe('false');
  });

  test('le doigt n’ouvre pas au survol ; toucher ailleurs ou quitter le mot ferme', async () => {
    jest.useFakeTimers();
    await boot('<p>Une aile delta et sa post-combustion.</p>');
    const [a, b] = $$('.gloss');
    pointer(a, 'pointerover', 'touch');
    jest.advanceTimersByTime(500);
    expect(a.getAttribute('aria-expanded')).toBe('false');
    a.click();
    b.click();
    expect([a, b].map((e) => e.getAttribute('aria-expanded'))).toEqual(['false', 'true']);
    pointer(document.getElementById('other'), 'pointerdown', 'touch');
    expect(b.getAttribute('aria-expanded')).toBe('false');
    b.click();
    b.dispatchEvent(new window.FocusEvent('focusout', { bubbles: true }));
    expect(b.getAttribute('aria-expanded')).toBe('false');
    await flush();
  });
});
