/**
 * Tests — point d'entrée de l'accueil (js/script.js) : chargement des données
 * avant auth.init(), rendu des sections, repli quand l'API ne répond pas.
 */

let attached = [];

afterEach(() => {
  attached.forEach(([target, type, fn]) => target.removeEventListener(type, fn));
  attached = [];
  jest.restoreAllMocks();
  delete global.auth;
});

const PAYLOAD = {
  home: { compare: [{ id: 1 }], wall: [{ name: 'p' }], wars: [{ slug: 'w' }] },
  stats: { airplanes: 830 },
};

function boot({ load = () => Promise.resolve(PAYLOAD) } = {}) {
  jest.resetModules();
  document.body.innerHTML = `
    <section class="lp-bento"></section>
    <section class="lp-compare"></section>
    <section class="lp-wall"></section>
    <section class="lp-frise"></section>
    <section class="lp-hero"></section>`;
  const order = [];
  const home = {
    data: {
      load: jest.fn(() => { order.push('load'); return load(); }),
      whenI18nReady: jest.fn(() => { order.push('i18n'); return Promise.resolve(); }),
    },
    bento: { render: jest.fn() },
    versus: { init: jest.fn() },
    wall: { render: jest.fn() },
    frise: { render: jest.fn() },
  };
  window.VH = { home };
  global.auth = { init: jest.fn(() => { order.push('auth'); return Promise.resolve(); }) };
  const docSpy = jest.spyOn(document, 'addEventListener');
  require('../js/script');
  const onReady = docSpy.mock.calls.find(([type]) => type === 'DOMContentLoaded')[1];
  docSpy.mock.calls.forEach(([type, fn]) => attached.push([document, type, fn]));
  docSpy.mockRestore();
  return { home, order, onReady };
}

describe('script.js — accueil', () => {
  test('les données partent avant auth.init(), puis les traductions sont attendues', async () => {
    const { order, onReady } = boot();
    await onReady();
    expect(order).toEqual(['load', 'auth', 'i18n']);
  });

  test('chaque section reçoit sa part de la charge utile', async () => {
    const { home, onReady } = boot();
    await onReady();
    expect(home.bento.render).toHaveBeenCalledWith(PAYLOAD.home, PAYLOAD.stats);
    expect(home.versus.init).toHaveBeenCalledWith(PAYLOAD.home.compare);
    expect(home.wall.render).toHaveBeenCalledWith(PAYLOAD.home.wall);
    expect(home.frise.render).toHaveBeenCalledWith(PAYLOAD.home.wars);
    document.querySelectorAll('.lp-bento, .lp-compare, .lp-wall, .lp-frise').forEach((s) => expect(s.hidden).toBe(false));
  });

  test('API en échec : sections dépendantes masquées, avertissement, hero intact', async () => {
    const warn = jest.spyOn(console, 'warn').mockImplementation(() => {});
    const failure = new Error('/api/home : 500');
    const { home, onReady } = boot({ load: () => Promise.reject(failure) });
    await onReady();
    expect(warn).toHaveBeenCalledWith('Accueil : données indisponibles', failure);
    document.querySelectorAll('.lp-bento, .lp-compare, .lp-wall, .lp-frise').forEach((s) => expect(s.hidden).toBe(true));
    expect(document.querySelector('.lp-hero').hidden).toBe(false);
    expect(home.bento.render).not.toHaveBeenCalled();
    expect(home.versus.init).not.toHaveBeenCalled();
    expect(home.wall.render).not.toHaveBeenCalled();
    expect(home.frise.render).not.toHaveBeenCalled();
  });
});
