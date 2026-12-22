/** Pages constructeurs : reprise dans la langue du visiteur (js/manufacturers.js). */
let page;

function boot({ served = 'fr', lang = 'fr' } = {}) {
  jest.resetModules();
  document.title = 'Boeing (1916 – aujourd’hui)';
  document.body.innerHTML = `<main><h1>Boeing</h1><div id="catalogue-content" data-lang="${served}">Histoire</div></main>`;
  window.history.replaceState(null, '', '/constructeurs/boeing');
  global.i18n = { currentLang: lang, isLoaded: true, t: (k) => k };
  window.i18n = global.i18n;
  global.auth = { init: jest.fn().mockResolvedValue() };
  window.nav = { updateAuthUI: jest.fn() };
  global.nav = window.nav;
  global.fetch = jest.fn().mockResolvedValue({
    ok: true,
    text: () => Promise.resolve('<title>Boeing (1916 – today)</title><main><div id="catalogue-content" data-lang="en">History</div></main>'),
  });
  page = require('../js/manufacturers');
}

afterEach(() => { delete global.fetch; delete global.auth; delete global.nav; delete window.nav; });

test('langue déjà servie : aucune requête, compte affiché', async () => {
  boot();
  await page.init();
  expect(fetch).not.toHaveBeenCalled();
  expect(window.nav.updateAuthUI).toHaveBeenCalled();
});

test('autre langue mémorisée : contenu et titre repris du serveur', async () => {
  boot({ lang: 'en' });
  await page.init();
  expect(fetch).toHaveBeenCalledWith('/constructeurs/boeing?lang=en');
  expect(document.querySelectorAll('main')).toHaveLength(1);
  expect(document.querySelector('main').textContent).toBe('History');
  expect(document.title).toBe('Boeing (1916 – today)');
});

test.each([
  ['hors ligne', () => Promise.reject(new Error('x'))],
  ['erreur du serveur', () => Promise.resolve({ ok: false })],
  ['réponse inattendue', () => Promise.resolve({ ok: true, text: () => Promise.resolve('<p>?</p>') })],
])('%s : la page servie reste', async (_, reply) => {
  boot({ lang: 'en' });
  global.fetch = jest.fn(reply);
  await page.init();
  expect(document.querySelector('main').textContent).toContain('Histoire');
});

test('traductions en retard : on attend, puis on continue', async () => {
  boot();
  global.i18n.isLoaded = false;
  const done = page.init();
  setTimeout(() => { global.i18n.isLoaded = true; }, 40);
  await done;
  expect(window.nav.updateAuthUI).toHaveBeenCalled();
});
