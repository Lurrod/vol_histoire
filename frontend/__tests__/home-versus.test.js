/**
 * Tests — VH.home.versus (js/home/versus.js) : comparateur de l'accueil,
 * sélection par défaut, barres face à face, meilleure valeur, liens.
 */

const NBSP = String.fromCharCode(0x00a0);
const METRICS = ['mach', 'combat_radius', 'thrust_total', 'mtow_t', 'ceiling', 'units_built'];

function plane(id, name, extra = {}) {
  return {
    id, name, path: '/details/' + name.toLowerCase().replace(/\W+/g, '-'),
    mach: 2, combat_radius: 1000, thrust_total: 150, mtow_t: 20, ceiling: 15000, units_built: 500, ...extra,
  };
}

const AIRCRAFT = [
  plane(1, 'Mirage 2000', { mach: 2.2, combat_radius: 700 }),
  plane(2, 'Rafale', { mach: 1.8, combat_radius: 1850, units_built: 2000 }),
  plane(3, 'F-15 Eagle', { mach: 2.5, combat_radius: 1967, ceiling: 18000, units_built: 1198 }),
];

function row(metric) {
  return `<div class="lp-vs__row" data-metric="${metric}">
    <span class="lp-vs__val lp-vs__val--a"></span>
    <span class="lp-vs__track lp-vs__track--a"><span class="lp-vs__bar"></span></span>
    <span class="lp-vs__track lp-vs__track--b"><span class="lp-vs__bar"></span></span>
    <span class="lp-vs__val lp-vs__val--b"></span></div>`;
}

let versus;

function boot() {
  jest.resetModules();
  document.body.innerHTML = `
    <section class="lp-compare">
      <select id="lp-vs-a"></select><select id="lp-vs-b"></select>
      ${METRICS.map(row).join('')}
      <a id="lp-vs-link-a"></a><a id="lp-vs-hangar"></a><a id="lp-vs-link-b"></a>
    </section>`;
  window.i18n = { currentLang: 'fr', isLoaded: true, t: (key, params) => key + (params ? JSON.stringify(params) : '') };
  window.VH = {};
  require('../js/home/home-data');
  versus = require('../js/home/versus');
}

const rowOf = (metric) => document.querySelector(`.lp-vs__row[data-metric="${metric}"]`);
const val = (metric, side) => rowOf(metric).querySelector('.lp-vs__val--' + side).textContent;
const bar = (metric, side) => rowOf(metric).querySelector('.lp-vs__track--' + side + ' .lp-vs__bar');
const selected = (id) => document.getElementById(id).value;

afterEach(() => { delete window.i18n; });

describe('versus — initialisation', () => {
  test('moins de deux avions : section masquée, rien d\'initialisé', () => {
    boot();
    expect(versus.init([plane(1, 'Seul')])).toBeNull();
    expect(document.querySelector('.lp-compare').hidden).toBe(true);
    boot();
    expect(versus.init(undefined)).toBeNull();
    expect(document.querySelector('.lp-compare').hidden).toBe(true);
  });

  test('sans section dans la page : ne plante pas', () => {
    boot();
    document.querySelector('.lp-compare').remove();
    expect(versus.init([])).toBeNull();
  });

  test('par défaut Rafale contre F-15 Eagle, listes remplies', () => {
    boot();
    versus.init(AIRCRAFT);
    expect(document.querySelectorAll('#lp-vs-a option')).toHaveLength(3);
    expect(selected('lp-vs-a')).toBe('2');
    expect(selected('lp-vs-b')).toBe('3');
    expect(document.querySelector('#lp-vs-a option').textContent).toBe('Mirage 2000');
  });

  test('défauts absents : les deux premiers avions', () => {
    boot();
    versus.init([plane(10, 'A'), plane(11, 'B'), plane(12, 'C')]);
    expect(selected('lp-vs-a')).toBe('10');
    expect(selected('lp-vs-b')).toBe('11');
  });

  test('un seul défaut présent : il est complété par un autre avion', () => {
    boot();
    versus.init([plane(10, 'A'), plane(11, 'F-15 Eagle')]);
    expect(selected('lp-vs-a')).toBe('10');
    expect(selected('lp-vs-b')).toBe('11');
    boot();
    versus.init([plane(10, 'Rafale'), plane(11, 'B')]);
    expect(selected('lp-vs-a')).toBe('10');
    expect(selected('lp-vs-b')).toBe('11');
  });

  test('pickDefaults : jamais deux fois le même avion', () => {
    boot();
    const [first, second] = versus.pickDefaults([plane(1, 'Rafale'), plane(2, 'Autre')]);
    expect(first.id).toBe(1);
    expect(second.id).toBe(2);
  });
});

describe('versus — rendu des mesures', () => {
  beforeEach(() => { boot(); versus.init(AIRCRAFT); });

  test('valeurs formatées avec leur unité', () => {
    expect(val('mach', 'a')).toBe('Mach 1,8');
    expect(val('mach', 'b')).toBe('Mach 2,5');
    expect(val('combat_radius', 'a')).toBe('1' + NBSP + '850 km');
    expect(val('thrust_total', 'a')).toBe('150 kN');
    expect(val('mtow_t', 'a')).toBe('20 t');
    expect(val('ceiling', 'b')).toBe('18' + NBSP + '000 m');
    expect(val('units_built', 'a')).toBe('2' + NBSP + '000');
  });

  test('barres rapportées au maximum de toute la sélection, la plus grande en or', () => {
    expect(bar('combat_radius', 'a').style.getPropertyValue('--v')).toBe(String(1850 / 1967));
    expect(bar('combat_radius', 'b').style.getPropertyValue('--v')).toBe('1');
    expect(bar('combat_radius', 'b').classList.contains('is-best')).toBe(true);
    expect(bar('combat_radius', 'a').classList.contains('is-best')).toBe(false);
    expect(bar('units_built', 'a').classList.contains('is-best')).toBe(true);
  });

  test('égalité : aucune des deux n\'est en or', () => {
    expect(bar('thrust_total', 'a').classList.contains('is-best')).toBe(false);
    expect(bar('thrust_total', 'b').classList.contains('is-best')).toBe(false);
  });

  test('liens vers les deux fiches et vers la comparaison du hangar', () => {
    expect(document.getElementById('lp-vs-link-a').getAttribute('href')).toBe('/details/rafale');
    expect(document.getElementById('lp-vs-link-a').textContent).toBe('home.lp.compare_sheet{"name":"Rafale"}');
    expect(document.getElementById('lp-vs-link-b').getAttribute('href')).toBe('/details/f-15-eagle');
    expect(document.getElementById('lp-vs-hangar').getAttribute('href')).toBe('/hangar?compare=2,3');
  });

  test('changer un select met tout à jour', () => {
    const selA = document.getElementById('lp-vs-a');
    selA.value = '1';
    selA.dispatchEvent(new window.Event('change'));
    expect(val('mach', 'a')).toBe('Mach 2,2');
    expect(document.getElementById('lp-vs-hangar').getAttribute('href')).toBe('/hangar?compare=1,3');
    const selB = document.getElementById('lp-vs-b');
    selB.value = '2';
    selB.dispatchEvent(new window.Event('change'));
    expect(document.getElementById('lp-vs-link-b').textContent).toContain('Rafale');
    expect(document.getElementById('lp-vs-hangar').getAttribute('href')).toBe('/hangar?compare=1,2');
  });

  test('sélection inconnue : l\'affichage précédent est conservé', () => {
    const before = document.getElementById('lp-vs-hangar').getAttribute('href');
    const selA = document.getElementById('lp-vs-a');
    selA.replaceChildren();
    selA.dispatchEvent(new window.Event('change'));
    expect(document.getElementById('lp-vs-hangar').getAttribute('href')).toBe(before);
  });
});

describe('versus — valeurs manquantes', () => {
  test('mesure inconnue : « n/a », barre vide, l\'autre côté gagne', () => {
    boot();
    versus.init([plane(1, 'Rafale', { ceiling: null }), plane(2, 'F-15 Eagle', { ceiling: 18000 })]);
    expect(val('ceiling', 'a')).toBe('home.lp.compare_na');
    expect(bar('ceiling', 'a').style.getPropertyValue('--v')).toBe('0');
    expect(bar('ceiling', 'a').classList.contains('is-best')).toBe(false);
    expect(bar('ceiling', 'b').classList.contains('is-best')).toBe(true);
  });

  test('inconnue des deux côtés : deux « n/a », aucune barre, aucun gagnant', () => {
    boot();
    versus.init([plane(1, 'Rafale', { mach: undefined }), plane(2, 'F-15 Eagle', { mach: undefined })]);
    expect(val('mach', 'a')).toBe('home.lp.compare_na');
    expect(val('mach', 'b')).toBe('home.lp.compare_na');
    expect(bar('mach', 'b').style.getPropertyValue('--v')).toBe('0');
    expect(bar('mach', 'a').classList.contains('is-best')).toBe(false);
    expect(bar('mach', 'b').classList.contains('is-best')).toBe(false);
  });

  test('valeur connue contre inconnue côté b : a gagne', () => {
    boot();
    versus.init([plane(1, 'Rafale'), plane(2, 'F-15 Eagle', { units_built: null })]);
    expect(bar('units_built', 'a').classList.contains('is-best')).toBe(true);
    expect(bar('units_built', 'b').classList.contains('is-best')).toBe(false);
  });

  test('maxima ignore les valeurs non finies', () => {
    boot();
    expect(versus.maxima([{ mach: 2 }, { mach: NaN }, { mach: 3 }, {}])).toEqual({ mach: 3 });
  });

  test('un maximum à zéro ne divise pas par zéro', () => {
    boot();
    versus.init([plane(1, 'Rafale', { units_built: 0 }), plane(2, 'F-15 Eagle', { units_built: 0 })]);
    expect(bar('units_built', 'a').style.getPropertyValue('--v')).toBe('0');
  });
});
