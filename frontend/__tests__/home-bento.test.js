/**
 * Tests — VH.home.bento (js/home/bento.js) : chiffres en direct, barres par
 * génération et décennie, classement des constructeurs, compteur à l'entrée
 * à l'écran.
 */

const NBSP = String.fromCharCode(0x00a0);

const HOME = {
  generations: [{ generation: 1, count: 10 }, { generation: 2, count: 40 }, { generation: 3, count: 20 }],
  decades: [{ decade: 1950, count: 5 }, { decade: 2010, count: 15 }],
  manufacturers: {
    total: 212,
    top: [
      { name: 'Dassault', country_code: 'FRA', count: 50 },
      { name: 'Inconnu', country_code: 'ZZZ', count: 25 },
      { name: 'Sans pays', country_code: null, count: 5 },
    ],
  },
  wall: [
    { name: 'Rafale', path: '/details/rafale' },
    { name: 'XB-70 Valkyrie', path: '/details/xb-70-valkyrie' },
  ],
};
const STATS = { airplanes: 830, countries: 35, wars: 61 };

let bento;
let roll;
let observers;

const PAGE = `
  <main>
    <span data-stat="airplanes">0</span><span data-stat="countries">0</span>
    <span data-stat="wars">0</span><span data-stat="nope">garde</span>
    <div class="lp-bento"><div class="lp-bento__grid" data-reveal>
      <a id="lp-feature" href="/hangar?q=XB-70"></a>
      <span id="lp-count">—</span>
      <ol id="lp-gens"></ol><ol id="lp-decades"></ol><ol id="lp-makers"></ol>
      <p id="lp-makers-note"></p>
    </div></div>
  </main>
  <footer><span data-stat="airplanes">pied</span></footer>`;

function boot({ withObserver = true, withRoll = true } = {}) {
  jest.resetModules();
  document.body.innerHTML = PAGE;
  window.i18n = { currentLang: 'fr', isLoaded: true, t: (key, params) => key + (params ? JSON.stringify(params) : '') };
  roll = { set: jest.fn() };
  window.VH = { shared: { ALPHA3_TO_ALPHA2: { FRA: 'FR' } } };
  if (withRoll) window.VH.rollingNumber = roll;
  observers = [];
  if (withObserver) {
    window.IntersectionObserver = function IO(cb) {
      this.cb = cb;
      this.observe = jest.fn();
      this.disconnect = jest.fn();
      observers.push(this);
    };
  } else {
    delete window.IntersectionObserver;
  }
  window.requestAnimationFrame = (cb) => { cb(0); return 1; };
  require('../js/home/home-data');
  bento = require('../js/home/bento');
}

afterEach(() => {
  delete window.IntersectionObserver;
  delete window.i18n;
});

describe('bento — chiffres en direct', () => {
  test('remplit les [data-stat] du <main>, pas ceux du pied de page', () => {
    boot();
    bento.setStats(STATS);
    expect(document.querySelector('main [data-stat="airplanes"]').textContent).toBe('830');
    expect(document.querySelector('main [data-stat="countries"]').textContent).toBe('35');
    expect(document.querySelector('footer [data-stat="airplanes"]').textContent).toBe('pied');
  });

  test('une statistique absente ou non numérique laisse le texte de repli', () => {
    boot();
    bento.setStats({ airplanes: 'x' });
    expect(document.querySelector('main [data-stat="airplanes"]').textContent).toBe('0');
    expect(document.querySelector('main [data-stat="nope"]').textContent).toBe('garde');
    bento.setStats(null);
    expect(document.querySelector('main [data-stat="wars"]').textContent).toBe('0');
  });
});

describe('bento — barres', () => {
  test('hauteur relative au maximum, valeur et libellé', () => {
    boot();
    bento.renderBars(document.getElementById('lp-gens'), [
      { value: 10, label: '1' }, { value: 40, label: '2' },
    ]);
    const items = document.querySelectorAll('#lp-gens li');
    expect(items).toHaveLength(2);
    expect(items[0].querySelector('.lp-bars__bar').style.getPropertyValue('--v')).toBe('0.25');
    expect(items[1].querySelector('.lp-bars__bar').style.getPropertyValue('--v')).toBe('1');
    expect(items[1].querySelector('.lp-bars__val').textContent).toBe('40');
    expect(items[0].querySelector('.lp-bars__key').textContent).toBe('1');
    expect(items[0].querySelector('.lp-bars__key').dataset.short).toBeUndefined();
  });

  test('libellé court conservé en data-short ; liste vide et valeurs nulles sans division par zéro', () => {
    boot();
    bento.renderBars(document.getElementById('lp-decades'), [{ value: 0, label: 'Années 1950', short: '’50' }]);
    const key = document.querySelector('#lp-decades .lp-bars__key');
    expect(key.dataset.short).toBe('’50');
    expect(document.querySelector('#lp-decades .lp-bars__bar').style.getPropertyValue('--v')).toBe('0');
    bento.renderBars(document.getElementById('lp-decades'), []);
    expect(document.querySelectorAll('#lp-decades li')).toHaveLength(0);
  });

  test('sans conteneur : ne plante pas', () => {
    boot();
    expect(() => bento.renderBars(null, [{ value: 1, label: 'x' }])).not.toThrow();
  });
});

describe('bento — constructeurs', () => {
  test('flagFor : alpha-3 → drapeau PNG, sinon null', () => {
    boot();
    expect(bento.flagFor('FRA')).toBe('/assets/flags/fr.png');
    expect(bento.flagFor('ZZZ')).toBeNull();
    expect(bento.flagFor(null)).toBeNull();
    delete window.VH.shared;
    expect(bento.flagFor('FRA')).toBeNull();
  });

  test('classement : drapeau seulement si connu, barre relative, note', () => {
    boot();
    bento.renderMakers(document.getElementById('lp-makers'), HOME.manufacturers);
    const rows = document.querySelectorAll('#lp-makers li');
    expect(rows).toHaveLength(3);
    expect(rows[0].querySelector('img').getAttribute('src')).toBe('/assets/flags/fr.png');
    expect(rows[0].querySelector('img').alt).toBe('');
    expect(rows[1].querySelector('img')).toBeNull();
    expect(rows[2].querySelector('img')).toBeNull();
    expect(rows[0].querySelector('.lp-ranks__name').textContent).toBe('Dassault');
    expect(rows[1].querySelector('.lp-ranks__bar').style.getPropertyValue('--v')).toBe('0.5');
    expect(rows[0].querySelector('.lp-ranks__val').textContent).toBe('50');
    expect(document.getElementById('lp-makers-note').textContent).toBe('home.lp.makers_note{"n":"212"}');
  });

  test('sans total, la note reste vide ; sans données ou sans liste, rien', () => {
    boot();
    const list = document.getElementById('lp-makers');
    bento.renderMakers(list, { top: [{ name: 'A', count: 1 }] });
    expect(document.getElementById('lp-makers-note').textContent).toBe('');
    bento.renderMakers(list, {});
    expect(list.children).toHaveLength(0);
    bento.renderMakers(list, undefined);
    bento.renderMakers(null, HOME.manufacturers);
  });

  test('sans note dans la page, ne plante pas', () => {
    boot();
    document.getElementById('lp-makers-note').remove();
    expect(() => bento.renderMakers(document.getElementById('lp-makers'), HOME.manufacturers)).not.toThrow();
  });
});

describe('bento — render', () => {
  test('génère barres, décennies (libellé long et court), constructeurs et lien de la vedette', () => {
    boot();
    bento.render(HOME, STATS);
    expect(document.querySelectorAll('#lp-gens li')).toHaveLength(3);
    const keys = document.querySelectorAll('#lp-decades .lp-bars__key');
    expect(keys[0].textContent).toBe('home.lp.decade{"n":1950}');
    expect(keys[0].dataset.short).toBe('’50');
    expect(keys[1].dataset.short).toBe('’10');
    expect(document.querySelectorAll('#lp-makers li')).toHaveLength(3);
    expect(document.getElementById('lp-feature').getAttribute('href')).toBe('/details/xb-70-valkyrie');
  });

  test('vedette absente du mur : le lien d\'origine reste', () => {
    boot();
    bento.render({ ...HOME, wall: [{ name: 'Rafale', path: '/details/rafale' }] }, STATS);
    expect(document.getElementById('lp-feature').getAttribute('href')).toBe('/hangar?q=XB-70');
    bento.render({ ...HOME, wall: [{ name: 'XB-70 Valkyrie' }] }, STATS);
    expect(document.getElementById('lp-feature').getAttribute('href')).toBe('/hangar?q=XB-70');
    bento.render({ ...HOME, wall: undefined }, STATS);
  });

  test('payload vide : rien ne plante', () => {
    boot();
    expect(() => bento.render({}, undefined)).not.toThrow();
    expect(document.querySelectorAll('#lp-gens li')).toHaveLength(0);
  });

  test('relie les cases par VH.home.links quand le module est chargé', () => {
    boot();
    const mount = jest.fn();
    window.VH.home.links = { mount };
    bento.render(HOME, STATS);
    expect(mount).toHaveBeenCalledWith(document.querySelector('.lp-bento__grid'));
  });

  test('sans lien de vedette dans la page : ne plante pas', () => {
    boot();
    document.getElementById('lp-feature').remove();
    expect(() => bento.render(HOME, STATS)).not.toThrow();
  });
});

describe('bento — révélation et compteur', () => {
  test('la grille est armée, puis le compteur roule à l\'entrée à l\'écran', () => {
    boot();
    bento.render(HOME, STATS);
    const grid = document.querySelector('[data-reveal]');
    expect(grid.classList.contains('is-armed')).toBe(true);
    expect(grid.classList.contains('is-in')).toBe(false);
    expect(roll.set).not.toHaveBeenCalled();

    // Une entrée qui ne croise pas l'écran ne déclenche rien.
    observers[0].cb([{ isIntersecting: false }]);
    expect(grid.classList.contains('is-in')).toBe(false);
    expect(observers[0].disconnect).not.toHaveBeenCalled();

    observers[0].cb([{ isIntersecting: true }]);
    expect(observers[0].disconnect).toHaveBeenCalledTimes(1);
    expect(grid.classList.contains('is-in')).toBe(true);
    expect(roll.set).toHaveBeenNthCalledWith(1, document.getElementById('lp-count'), 0);
    expect(roll.set).toHaveBeenNthCalledWith(2, document.getElementById('lp-count'), 830);
    expect(document.getElementById('lp-count').textContent).toBe('');
  });

  test('sans IntersectionObserver : affichage immédiat', () => {
    boot({ withObserver: false });
    bento.render(HOME, STATS);
    const grid = document.querySelector('[data-reveal]');
    expect(grid.classList.contains('is-in')).toBe(true);
    expect(grid.classList.contains('is-armed')).toBe(false);
    expect(roll.set).toHaveBeenCalledTimes(2);
  });

  test('sans odomètre : le nombre est écrit tel quel', () => {
    boot({ withObserver: false, withRoll: false });
    bento.render(HOME, STATS);
    expect(document.getElementById('lp-count').textContent).toBe('830');
  });

  test('total inconnu : le compteur n\'est pas touché', () => {
    boot({ withObserver: false });
    bento.render(HOME, {});
    expect(document.getElementById('lp-count').textContent).toBe('—');
    expect(roll.set).not.toHaveBeenCalled();
  });

  test('sans compteur dans la page : ne plante pas', () => {
    boot({ withObserver: false });
    document.getElementById('lp-count').remove();
    expect(() => bento.render(HOME, STATS)).not.toThrow();
  });

  test('sans grille à révéler : rien n\'est armé', () => {
    boot();
    document.querySelector('[data-reveal]').remove();
    bento.render(HOME, STATS);
    expect(observers).toHaveLength(0);
  });

  test('grands nombres groupés avec l\'espace insécable', () => {
    boot();
    bento.setStats({ airplanes: 1234 });
    expect(document.querySelector('main [data-stat="airplanes"]').textContent).toBe('1' + NBSP + '234');
  });
});
