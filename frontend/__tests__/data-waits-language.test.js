/**
 * Pages à données : le rendu attend le dictionnaire. Reçus avant lui (connexion
 * lente), les avions s'affichaient avec des clés brutes (« hangar.results »,
 * « hangar.next_page ») qui restaient à l'écran.
 */
let release;

beforeEach(() => {
  jest.resetModules();
  const ready = new Promise((r) => { release = r; });
  global.i18n = { isLoaded: false, currentLang: 'fr', t: (k) => k, ready: jest.fn(() => ready) };
  global.showToast = jest.fn();
  document.body.innerHTML = '<div id="col-content"></div>';
});

afterEach(() => { ['i18n', 'auth', 'showToast'].forEach((name) => { delete global[name]; }); });

const respond = (body) => jest.fn(() => Promise.resolve({ ok: true, status: 200, json: () => Promise.resolve(body) }));
const flush = async () => { for (let i = 0; i < 12; i++) await Promise.resolve(); };

/** Rien n'est rendu tant que la langue manque ; tout l'est ensuite. */
async function expectWaits(load, rendered) {
  const done = load();
  await flush();
  expect(global.i18n.ready).toHaveBeenCalledTimes(1);
  expect(rendered).not.toHaveBeenCalled();
  release();
  await done;
  expect(rendered).toHaveBeenCalled();
}

test('hangar', async () => {
  const render = Object.fromEntries(['showLoading', 'lockPagination', 'clearLoading', 'showResults', 'renderPagination', 'updateResultsCount', 'updateStats']
    .map((name) => [name, jest.fn()]));
  global.auth = { fetchWithTimeout: respond({ data: [{ id: 1 }], total: 1 }) };
  window.VH = { hangar: { render, filters: {} } };
  require('../js/hangar/data');
  const state = { filters: {}, currentPage: 1, itemsPerPage: 6, sort: 'default', aircraft: [] };
  await expectWaits(() => window.VH.hangar.data.loadAircraft(state), render.showResults);
  expect(render.updateResultsCount).toHaveBeenCalledWith(state);
});

test('favoris', async () => {
  const render = { renderSkeletons: jest.fn(), applyFiltersAndRender: jest.fn() };
  global.auth = { authFetch: respond([{ id: 1 }]) };
  window.VH = { favorites: { render, toolbar: { populateFilterOptions: jest.fn() }, filters: { computeStats: () => ({}) } }, rollingNumber: { set: jest.fn() } };
  require('../js/favorites/data');
  await expectWaits(() => window.VH.favorites.data.loadFavorites({ favorites: [] }), render.applyFiltersAndRender);
});

test('photo de la page de connexion', async () => {
  const fillCredit = jest.fn();
  window.VH = { shared: { photoCredit: { fillCredit } } };
  document.body.innerHTML = '<div class="auth-visual"><p class="auth-photo-caption" hidden><span class="auth-photo-credit"></span></p></div>';
  const visual = require('../js/login/visual');
  const plane = { id: 1, name: visual.SHOWCASE[0], image_url: '/a.jpg', image_licence: 'Public domain' };
  const fetchImpl = respond({ data: [plane], ...plane });
  fetchImpl.mockImplementationOnce(() => Promise.resolve({ ok: true, json: () => Promise.resolve({ data: [plane] }) }))
    .mockImplementationOnce(() => Promise.resolve({ ok: true, json: () => Promise.resolve(plane) }));
  await expectWaits(() => visual.load(document.querySelector('.auth-visual'), fetchImpl, () => 0), fillCredit);
});

test('collection des réglages', async () => {
  const setFavoriteCount = jest.fn();
  global.auth = { authFetch: respond([]) };
  window.VH = { settings: { ui: { API_BASE: '/api', tr: (k, f) => f }, identity: { setFavoriteCount } } };
  require('../js/settings/collection');
  await expectWaits(() => window.VH.settings.collection.load(), setFavoriteCount);
});
