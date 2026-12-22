/**
 * Tests DOM — frontend/js/timeline/{render,conflicts,sheet}.js
 * Rendu de la piste horizontale (panneaux de décennie, colonnes d'année,
 * années vides, densité, filtre actif), bandes de conflits placées d'après
 * la mise en page (mockée : jsdom n'en calcule aucune) et tiroir d'une année
 * (ouverture par délégation, contenu, navigation, fermeture animée).
 */
global.escapeHtml = (s) => String(s == null ? '' : s).replace(/[&<>"']/g, c => ({
  '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;',
}[c]));
const fakeT = (key) => key;
const I18N = { currentLang: 'fr', t: fakeT, isLoaded: true };
window.i18n = I18N;
window.VH = {
  shared: {
    buildDetailsPath: (id, name) => `/details/${String(name).toLowerCase().replace(/[^a-z0-9]+/g, '-')}-${id}`,
    picture: {
      pictureHtml: (src, o) => window.VH.html`<picture data-src="${src}" data-sizes="${o.sizes || ''}"><img alt="${o.alt}"></picture>`,
    },
  },
};

const { loadMotion } = require('./helpers/motion-env');
loadMotion(['.tl-sheet.is-closing']);
const util = require('../js/timeline/util');
require('../js/timeline/era');
const data = require('../js/timeline/data');
const render = require('../js/timeline/render');
const conflicts = require('../js/timeline/conflicts');
const sheet = require('../js/timeline/sheet');

const motion = window.VH.motion;

/* Comme timeline.js : les conflits d'abord, puis leur placement. */
function showWars(wars) {
  conflicts.setWars(wars);
  conflicts.place();
}

/* ---------------------------------------------------------------------- */
/* Jeu de données                                                          */
/* ---------------------------------------------------------------------- */

const plane = (id, extra = {}) => ({
  id, name: `A${id}`, image_url: `/assets/airplanes/a${id}.jpg`, year: 1950, year_source: 'service',
  status: 'En service', units_built: null, country_name: 'URSS', country_name_en: 'USSR',
  type_name: 'Chasseur', type_name_en: 'Fighter', ...extra,
});

const DECADES = [
  {
    decade: 1940,
    events: [],
    aircraft: [plane(1, { name: 'Proto', year: 1946, year_source: 'first_flight', status: 'En développement', units_built: 3 })],
  },
  {
    decade: 1950,
    events: [
      {
        kind: 'war', title_fr: 'Corée', title_en: 'Korea', body_fr: 'Premiers duels <jets>', body_en: 'First jet duels',
        quote_author_fr: 'Un pilote', event_date: '1950-06-25',
        airplane: { id: 7, name: 'MiG-15', image_url: '/assets/airplanes/mig15.jpg' },
      },
      { title_fr: 'Sans genre', body_fr: 'Texte', event_date: '1953-01-01' },
    ],
    aircraft: [
      plane(7, { name: 'MiG-15', units_built: 10 }),
      plane(2, { name: 'F-86 Sabre', name_en: 'F-86 EN', units_built: 9000, country_name: 'France', country_name_en: 'France' }),
      plane(3, { name: 'Sans photo', year: 1953, image_url: null, units_built: 5 }),
    ],
  },
];

const WARS = [
  { slug: 'coree', name: 'Guerre de Corée', name_en: 'Korean War', start_year: 1950, end_year: 1953, era_decade: 1950, aircraft_ids: [7] },
  { slug: 'afghanistan', name: 'Afghanistan', start_year: 2001, end_year: null, era_decade: 2000, aircraft_ids: [] },
  { slug: 'suez', name: 'Suez', start_year: 1956, end_year: 1956, era_decade: 1950, aircraft_ids: [2] },
];

const DIALOG = `
  <dialog id="tl-sheet" class="tl-sheet" aria-labelledby="tl-sheet-title">
    <div class="tl-sheet-inner">
      <div class="tl-sheet-head">
        <button type="button" class="tl-sheet-nav" data-sheet="prev"><span class="tl-sheet-nav-year"></span></button>
        <div class="tl-sheet-heading">
          <h2 id="tl-sheet-title" class="tl-sheet-title">1945</h2>
          <p class="tl-sheet-meta"></p>
        </div>
        <button type="button" class="tl-sheet-nav" data-sheet="next"><span class="tl-sheet-nav-year"></span></button>
        <button type="button" class="tl-sheet-close"></button>
      </div>
      <div class="tl-sheet-body"></div>
    </div>
  </dialog>`;

/* jsdom n'implémente pas showModal / close du <dialog> : on pose l'attribut. */
function polyfillDialog() {
  const dlg = document.getElementById('tl-sheet');
  if (!dlg) return null;
  dlg.showModal = jest.fn(() => dlg.setAttribute('open', ''));
  dlg.close = jest.fn(() => dlg.removeAttribute('open'));
  return dlg;
}

function mount(decades = DECADES, wars = WARS, lens = null) {
  document.body.innerHTML = `<div id="tl-chapters"></div>${DIALOG}`;
  render.renderChapters(decades, wars, lens);
  const dlg = polyfillDialog();
  sheet.update(decades, wars, lens);
  return dlg;
}

const $ = (sel, root = document) => root.querySelector(sel);
const $$ = (sel, root = document) => Array.from(root.querySelectorAll(sel));
const text = (sel, root = document) => $(sel, root).textContent;

beforeEach(() => {
  I18N.currentLang = 'fr';
  I18N.t = fakeT;
  window.VH.motion = motion;
});

afterEach(() => {
  jest.useRealTimers();
  jest.restoreAllMocks();
  delete window.matchMedia;
  window.VH.motion = motion;
  sheet._reset();
  conflicts._reset();
  document.body.innerHTML = '';
});

/* ---------------------------------------------------------------------- */
/* render                                                                  */
/* ---------------------------------------------------------------------- */

describe('render.renderChapters : chapitres et panneaux', () => {
  test('une section par décennie, panneau puis colonnes d\'année', () => {
    mount();
    const chapters = $$('.tl-chapter');
    expect(chapters.map(c => c.dataset.decade)).toEqual(['1940', '1950']);
    expect(chapters[0].id).toBe('ch-1940');
    expect(chapters[0].getAttribute('aria-labelledby')).toBe('ch-1940-title');
    expect($('.tl-panel', chapters[0])).not.toBeNull();
    expect($$('.tl-year', chapters[0]).map(li => li.dataset.year)).toEqual(['1945', '1946', '1947', '1948', '1949']);
    expect($$('.tl-year', chapters[1])).toHaveLength(10);
  });

  test('panneau : repères de chapitre, plage d\'années, compteurs, lien hangar', () => {
    mount();
    const [first, second] = $$('.tl-panel');
    expect(text('.tl-panel-meta', first)).toContain('Chapitre · 01');
    expect(text('.tl-panel-meta', first)).toContain('1945–1949');
    expect(text('.tl-panel-meta', second)).toContain('Chapitre · 02');
    expect(text('.tl-panel-meta', second)).toContain('1950–1959');
    expect(text('.tl-panel-decade', second)).toBe('1950');
    // La frise commence en 1945 : le premier chapitre l'affiche, pas « 1940 ».
    expect(text('.tl-panel-decade', first)).toBe('1945');
    expect($('.tl-panel-title', second).id).toBe('ch-1950-title');
    expect(text('.tl-panel-counts', first)).toBe('événements · appareil');
    expect(text('.tl-panel-counts', second)).toBe('événements · appareils');
    const link = $('.tl-hangar-link', second);
    expect(link.getAttribute('href')).toBe('/hangar?decade=1950');
    expect(link.textContent).toContain('Voir ces 3 appareils dans le hangar');
  });

  test('panneau : les conflits de la décennie sont listés avec leurs années', () => {
    mount();
    const [first, second] = $$('.tl-panel');
    expect($('.tl-panel-wars', first)).toBeNull();
    const links = $$('.tl-panel-wars a', second);
    expect(links.map(a => a.getAttribute('href'))).toEqual(['/conflits/coree', '/conflits/suez']);
    expect(links[0].textContent).toContain('Guerre de Corée');
    expect(links[0].textContent).toContain('1950–1953');
    expect(links[1].textContent).toContain('1956');
  });

  test('panneau : conflit en langue anglaise', () => {
    I18N.currentLang = 'en';
    mount();
    expect($('.tl-panel-wars a span').textContent).toBe('Korean War');
  });

  test('textes d\'époque lus dans i18n', () => {
    I18N.t = (key) => `T:${key}`;
    mount();
    const second = $$('.tl-panel')[1];
    expect(text('.tl-panel-label', second)).toBe('T:timeline.era_1950_label2');
    expect(text('.tl-panel-title', second)).toBe('T:timeline.era_1950_title2');
    expect(text('.tl-panel-text', second)).toBe('T:timeline.era_1950_narrative');
  });

  test('la liste des conflits #tl-wars est créée vide, après les chapitres', () => {
    mount();
    const list = document.getElementById('tl-wars');
    expect(list.tagName).toBe('UL');
    expect(list.children).toHaveLength(0);
    expect(list.getAttribute('aria-label')).toBe('Conflits');
    expect(list.previousElementSibling.classList.contains('tl-chapter')).toBe(true);
  });

  test('sans conteneur : ne fait rien', () => {
    document.body.innerHTML = '';
    expect(() => render.renderChapters(DECADES)).not.toThrow();
    expect(() => render.renderMessage('x')).not.toThrow();
  });

  test('valeurs par défaut : sans conflits ni filtre', () => {
    document.body.innerHTML = '<div id="tl-chapters"></div>';
    render.renderChapters(DECADES);
    expect($$('.tl-panel-wars')).toHaveLength(0);
    expect($$('.tl-lens-empty')).toHaveLength(0);
  });
});

describe('render : colonnes d\'année', () => {
  test('repère : année, nombre d\'appareils, libellé accessible', () => {
    mount();
    const tick = $('.tl-tick[data-year="1950"]');
    expect(tick.disabled).toBe(false);
    expect(tick.getAttribute('aria-haspopup')).toBe('dialog');
    expect(tick.getAttribute('aria-label')).toBe('1950 — appareils — événement');
    expect(text('.tl-tick-year', tick)).toBe('1950');
    expect(text('.tl-tick-count', tick)).toBe('2');
    const one = $('.tl-tick[data-year="1946"]');
    expect(one.getAttribute('aria-label')).toBe('1946 — appareil');
  });

  test('année vide : is-empty, bouton désactivé, aucun compteur', () => {
    mount();
    const li = $('#y-1947');
    expect(li.classList.contains('is-empty')).toBe(true);
    expect(li.dataset.count).toBe('0');
    const tick = $('.tl-tick', li);
    expect(tick.disabled).toBe(true);
    expect(text('.tl-tick-count', tick)).toBe('');
    expect($('#y-1950').classList.contains('is-empty')).toBe(false);
  });

  test('année avec seul un événement : active', () => {
    const decades = [{ decade: 1950, events: [{ title_fr: 'E', event_date: '1951-02-02' }], aircraft: [] }];
    mount(decades, []);
    const li = $('#y-1951');
    expect(li.classList.contains('is-empty')).toBe(false);
    expect($('.tl-tick', li).disabled).toBe(false);
  });

  test('densité --d : proportion du maximum, 0 pour une année vide', () => {
    mount();
    expect($('#y-1950').style.getPropertyValue('--d')).toBe('1.000');
    expect($('#y-1953').style.getPropertyValue('--d')).toBe('0.500');
    expect($('#y-1946').style.getPropertyValue('--d')).toBe('0.500');
    expect($('#y-1947').style.getPropertyValue('--d')).toBe('0.000');
  });

  test('placeDensity : maximum nul → 0 partout', () => {
    document.body.innerHTML = '<div id="r"><ol><li class="tl-year" data-count="3"></li></ol></div>';
    const root = document.getElementById('r');
    render.placeDensity(root, 0);
    expect($('.tl-year', root).style.getPropertyValue('--d')).toBe('0');
    $('.tl-year', root).dataset.count = 'x';
    render.placeDensity(root, 4);
    expect($('.tl-year', root).style.getPropertyValue('--d')).toBe('0.000');
  });

  test('appareils marquants : lien, photo, pays, pastille de premier vol', () => {
    mount();
    const proto = $('#y-1946 .tl-plane');
    expect(proto.classList.contains('is-proto')).toBe(true);
    expect(proto.getAttribute('href')).toBe('/details/proto-1');
    expect(proto.dataset.morphId).toBe('1');
    expect(text('.tl-plane-tag', proto)).toBe('En développement');
    expect($('.tl-plane-img picture', proto).dataset.src).toBe('/assets/airplanes/a1.jpg');
    // Photo dimensionnée à la vignette, pas à la largeur de l'écran.
    expect($('.tl-plane-img picture', proto).dataset.sizes).toBe('(max-width: 29.99em) 5.5rem, 12rem');
    const service = $('#y-1950 .tl-plane');
    expect(service.classList.contains('is-proto')).toBe(false);
    expect($('.tl-plane-tag', service)).toBeNull();
    expect(text('.tl-plane-meta', service)).toBe('URSS');
    expect($$('#y-1950 .tl-plane')).toHaveLength(2);
  });

  test('appareil sans photo : emplacement vide ; nom anglais en anglais', () => {
    I18N.currentLang = 'en';
    mount();
    expect($('#y-1953 .tl-plane-img').innerHTML).toBe('');
    expect($$('#y-1950 .tl-plane-name').map(n => n.textContent)).toContain('F-86 EN');
    expect($$('#y-1950 .tl-plane-meta').map(n => n.textContent)).toContain('France');
  });

  test('événement : genre, date, bouton d\'ouverture, texte échappé', () => {
    mount();
    const ev = $('#y-1950 .tl-event');
    expect(ev.dataset.kind).toBe('war');
    expect($('time', ev).getAttribute('datetime')).toBe('1950-06-25');
    expect($('time', ev).textContent).toMatch(/25 juin 1950/);
    const open = $('.tl-event-open', ev);
    expect(open.dataset.year).toBe('1950');
    expect(open.getAttribute('aria-haspopup')).toBe('dialog');
    expect(open.textContent).toBe('Corée');
    expect(text('.tl-event-text', ev)).toBe('Premiers duels <jets>');
    expect($('.tl-event-text', ev).children).toHaveLength(0);
    expect($('#y-1953 .tl-event').dataset.kind).toBe('milestone');
  });

  test('événement sans date : année vide dans le bouton', () => {
    expect(String(render.renderEvent({ title_fr: 'Sans date' }))).toContain('data-year=""');
  });
});

describe('render : filtre actif', () => {
  const lens = { nation: 'Chine', type: 'Chasseur', nationLabel: 'Chine', typeLabel: 'Chasseur' };

  test('décennie sans appareil sous filtre : message vide, pas de lien hangar', () => {
    const filtered = data.applyLens(DECADES, WARS, lens);
    mount(filtered.decades, filtered.wars, lens);
    const panel = $$('.tl-panel')[0];
    expect(text('.tl-lens-empty', panel)).toBe('Aucun appareil pour ce filtre dans cette décennie.');
    expect($('.tl-hangar-link', panel)).toBeNull();
    expect($$('.tl-year:not(.is-empty)', $$('.tl-chapter')[0])).toHaveLength(0);
  });

  test('le message reçoit les libellés du filtre', () => {
    I18N.t = jest.fn((key, p) => (key === 'timeline.lens_empty_decade' ? `Rien pour ${p.lens}` : key));
    const filtered = data.applyLens(DECADES, WARS, lens);
    mount(filtered.decades, filtered.wars, lens);
    expect(text('.tl-lens-empty')).toBe('Rien pour Chine · Chasseur');
  });

  test('sans filtre : jamais de message vide, même sans appareil', () => {
    mount([{ decade: 1960, events: [{ title_fr: 'E', event_date: '1961-01-01' }], aircraft: [] }], []);
    expect($('.tl-lens-empty')).toBeNull();
    expect($('.tl-hangar-link')).toBeNull();
  });

  test('filtre qui garde des appareils : le lien hangar porte le filtre', () => {
    const l = { nation: 'URSS', type: null };
    const filtered = data.applyLens(DECADES, WARS, l);
    mount(filtered.decades, filtered.wars, l);
    const link = $$('.tl-hangar-link')[1];
    expect(link.getAttribute('href')).toBe('/hangar?decade=1950&country=URSS');
    expect($('.tl-lens-empty')).toBeNull();
  });
});

describe('render.renderMessage', () => {
  test('remplace les chapitres par un message échappé', () => {
    document.body.innerHTML = '<div id="tl-chapters"><section>x</section></div>';
    render.renderMessage('Erreur <b>');
    expect($('#tl-chapters .tl-empty-msg').textContent).toBe('Erreur <b>');
    expect($$('#tl-chapters section')).toHaveLength(0);
  });
});

/* ---------------------------------------------------------------------- */
/* conflicts                                                               */
/* ---------------------------------------------------------------------- */

describe('conflicts.place / render', () => {
  // Piste de dix colonnes de 100 px (1950–1959) à partir de x = 40.
  function mountTrack() {
    document.body.innerHTML = '<div id="tl-chapters"><ol>' +
      Array.from({ length: 10 }, (_, i) => `<li class="tl-year" data-year="${1950 + i}"></li>`).join('') +
      '</ol><ul id="tl-wars"></ul></div>';
    const track = document.getElementById('tl-chapters');
    jest.spyOn(track, 'getBoundingClientRect').mockReturnValue({ left: 40 });
    $$('.tl-year').forEach((li, i) => {
      jest.spyOn(li, 'getBoundingClientRect').mockReturnValue({ left: 40 + i * 100, right: 140 + i * 100 });
    });
    return track;
  }

  test('readColumns : positions relatives à la piste', () => {
    const track = mountTrack();
    const cols = conflicts.readColumns(track);
    expect(cols).toHaveLength(10);
    expect(cols[0]).toEqual({ year: 1950, left: 0, right: 100 });
    expect(cols[9]).toEqual({ year: 1959, left: 900, right: 1000 });
  });

  test('une bande par conflit, positionnée sur ses colonnes et dans son couloir', () => {
    const track = mountTrack();
    showWars([
      { slug: 'coree', name: 'Guerre de Corée', start_year: 1950, end_year: 1953 },
      { slug: 'suez', name: 'Suez', start_year: 1952, end_year: 1952 },
      { slug: 'ongoing', name: 'En cours', start_year: 1958, end_year: null },
    ]);
    const items = $$('#tl-wars .tl-war');
    expect(items).toHaveLength(3);
    const a = $('a', items[0]);
    expect(a.getAttribute('href')).toBe('/conflits/coree');
    expect(a.title).toBe('Guerre de Corée · 1950–1953');
    expect(text('.tl-war-name', items[0])).toBe('Guerre de Corée');
    expect(items[0].style.getPropertyValue('--x')).toBe('0px');
    expect(items[0].style.getPropertyValue('--w')).toBe('400px');
    expect(items[0].style.getPropertyValue('--lane')).toBe('0');
    expect(items[1].style.getPropertyValue('--x')).toBe('200px');
    expect(items[1].style.getPropertyValue('--w')).toBe('100px');
    expect(items[1].style.getPropertyValue('--lane')).toBe('1');
    expect(items[2].style.getPropertyValue('--x')).toBe('800px');
    expect(items[2].style.getPropertyValue('--lane')).toBe('0');
    expect(track.style.getPropertyValue('--lanes')).toBe('2');
    expect(items[2].classList.contains('is-ongoing')).toBe(true);
    expect(items[0].classList.contains('is-ongoing')).toBe(false);
  });

  test('bande étroite : is-tight sous 72 px', () => {
    const track = mountTrack();
    $$('.tl-year').forEach((li, i) => {
      li.getBoundingClientRect.mockReturnValue({ left: 40 + i * 50, right: 90 + i * 50 });
    });
    showWars([{ slug: 's', name: 'Suez', start_year: 1952, end_year: 1952 }]);
    expect($('#tl-wars .tl-war').classList.contains('is-tight')).toBe(true);
    expect(track.style.getPropertyValue('--lanes')).toBe('1');
  });

  test('nom anglais en anglais', () => {
    mountTrack();
    I18N.currentLang = 'en';
    showWars([{ slug: 'k', name: 'Corée', name_en: 'Korea', start_year: 1950, end_year: 1951 }]);
    expect(text('.tl-war-name')).toBe('Korea');
  });

  test('conflits hors frise écartés ; entrée non tableau → liste vide', () => {
    mountTrack();
    showWars([{ slug: 'x', name: 'X', start_year: 1990, end_year: 1991 }, { slug: 'y', name: 'Y' }]);
    expect($$('#tl-wars .tl-war')).toHaveLength(0);
    showWars([{ slug: 'k', name: 'K', start_year: 1950, end_year: 1951 }]);
    expect($$('#tl-wars .tl-war')).toHaveLength(1);
    showWars(null);
    expect($$('#tl-wars .tl-war')).toHaveLength(0);
  });

  test('place() rejoue le dernier jeu de conflits (piste redimensionnée)', () => {
    mountTrack();
    showWars([{ slug: 'k', name: 'K', start_year: 1950, end_year: 1951 }]);
    $$('.tl-year').forEach((li, i) => {
      li.getBoundingClientRect.mockReturnValue({ left: 40 + i * 200, right: 240 + i * 200 });
    });
    conflicts.place();
    expect($('#tl-wars .tl-war').style.getPropertyValue('--w')).toBe('400px');
  });

  test('liste masquée (frise verticale) : vidée, rien posé', () => {
    mountTrack();
    showWars([{ slug: 'k', name: 'K', start_year: 1950, end_year: 1951 }]);
    expect($$('#tl-wars .tl-war')).toHaveLength(1);
    const real = window.getComputedStyle.bind(window);
    jest.spyOn(window, 'getComputedStyle').mockImplementation(el => (el.id === 'tl-wars' ? { display: 'none' } : real(el)));
    conflicts.place();
    expect($$('#tl-wars .tl-war')).toHaveLength(0);
  });

  test('sans piste ou sans liste : sans effet', () => {
    document.body.innerHTML = '';
    expect(() => showWars([{ slug: 'k', start_year: 1950 }])).not.toThrow();
    document.body.innerHTML = '<div id="tl-chapters"></div>';
    expect(() => conflicts.place()).not.toThrow();
  });
});

/* ---------------------------------------------------------------------- */
/* sheet                                                                   */
/* ---------------------------------------------------------------------- */

describe('sheet : ouverture', () => {
  test('clic sur un repère : tiroir ouvert sur l\'année', () => {
    const dlg = mount();
    $('.tl-tick[data-year="1950"]').click();
    expect(dlg.showModal).toHaveBeenCalledTimes(1);
    expect(dlg.hasAttribute('open')).toBe(true);
    expect(dlg.dataset.year).toBe('1950');
    expect(text('#tl-sheet-title')).toBe('1950');
    expect(text('.tl-sheet-meta')).toBe('appareils · événement');
  });

  test('clic sur le titre d\'un événement : ouvre l\'année de l\'événement', () => {
    const dlg = mount();
    $('.tl-event-open[data-year="1953"]').click();
    expect(dlg.dataset.year).toBe('1953');
  });

  test('clic ailleurs sur la piste, repère désactivé ou année inconnue : rien', () => {
    const dlg = mount();
    $('#y-1950 .tl-year-planes').click();
    expect(dlg.showModal).not.toHaveBeenCalled();
    const empty = $('#y-1947 .tl-tick');
    empty.dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
    expect(dlg.showModal).not.toHaveBeenCalled();
    expect(sheet.open(2100)).toBe(false);
    expect(sheet.open('abc')).toBe(false);
  });

  test('showModal indisponible ou qui lève : repli par l\'attribut open', () => {
    const dlg = mount();
    dlg.showModal = jest.fn(() => { throw new Error('InvalidStateError'); });
    expect(sheet.open(1950)).toBe(true);
    expect(dlg.hasAttribute('open')).toBe(true);
  });

  test('tiroir déjà ouvert : pas de second showModal, contenu remplacé', () => {
    const dlg = mount();
    sheet.open(1950);
    sheet.open(1946);
    expect(dlg.showModal).toHaveBeenCalledTimes(1);
    expect(dlg.dataset.year).toBe('1946');
  });

  test('plusieurs update() ne dupliquent pas les écouteurs', () => {
    const dlg = mount();
    sheet.update(DECADES, WARS, null);
    sheet.update(DECADES, WARS, null);
    $('.tl-tick[data-year="1950"]').click();
    expect(dlg.showModal).toHaveBeenCalledTimes(1);
  });
});

describe('sheet : contenu', () => {
  test('événements : titre, texte, citation, appareil lié', () => {
    mount();
    sheet.open(1950);
    const ev = $('.tl-sheet-event');
    expect(text('.tl-sheet-event-title', ev)).toBe('Corée');
    expect(text('.tl-sheet-event-text', ev)).toBe('Premiers duels <jets>');
    expect(text('.tl-sheet-event-author', ev)).toBe('— Un pilote');
    expect(text('.tl-event-kind', ev)).toBe('');
    expect($('time', ev).dateTime).toBe('1950-06-25');
    const plane7 = $('.tl-sheet-plane', ev);
    expect(plane7.getAttribute('href')).toBe('/details/mig-15-7');
    expect(text('.tl-sheet-plane-name', plane7)).toBe('MiG-15');
    expect($('.tl-sheet-plane-img img', plane7)).not.toBeNull();
    expect($('i.fa-arrow-right', plane7).getAttribute('aria-hidden')).toBe('true');
  });

  test('événement sans citation ni appareil ni image', () => {
    mount();
    sheet.open(1953);
    const ev = $('.tl-sheet-event');
    expect($('.tl-sheet-event-author', ev)).toBeNull();
    expect($('.tl-sheet-plane', ev)).toBeNull();
    const noImg = [{ decade: 1950, events: [{ title_fr: 'E', event_date: '1951-01-01', airplane: { id: 9, name: 'Z' } }], aircraft: [] }];
    sheet.update(noImg, [], null);
    sheet.open(1951);
    expect($('.tl-sheet-plane-img').children).toHaveLength(0);
  });

  test('appareils : une puce par appareil, pastille de premier vol, photo facultative', () => {
    mount();
    sheet.open(1946);
    const chip = $('.tl-chip');
    expect(chip.classList.contains('is-proto')).toBe(true);
    expect(text('.tl-chip-tag', chip)).toBe('En développement');
    expect(text('.tl-chip-name', chip)).toBe('Proto');
    expect($('.tl-chip-img picture', chip)).not.toBeNull();
    expect($('.tl-chip-img', chip).getAttribute('aria-hidden')).toBe('true');
    sheet.open(1953);
    const plain = $('.tl-chip');
    expect(plain.classList.contains('is-proto')).toBe(false);
    expect($('.tl-chip-tag', plain)).toBeNull();
    expect($('.tl-chip-img', plain).children).toHaveLength(0);
    expect(text('.tl-sheet-meta')).toBe('appareil · événement');
  });

  test('année sans appareil : message vide, mais événements affichés', () => {
    mount();
    sheet.open(1947);
    expect(text('.tl-sheet-empty')).toBe('Aucun appareil cette année.');
    expect($('.tl-chips')).toBeNull();
    expect(text('.tl-sheet-meta')).toBe('appareils');
  });

  test('conflits en cours pendant l\'année, lien et années', () => {
    mount();
    sheet.open(1952);
    const links = $$('.tl-sheet-wars a');
    expect(links.map(a => a.getAttribute('href'))).toEqual(['/conflits/coree']);
    expect(text('.tl-sheet-war-name', links[0])).toBe('Guerre de Corée');
    expect(text('.tl-sheet-war-years', links[0])).toBe('1950–1953');
    sheet.open(1946);
    expect($('.tl-sheet-wars')).toBeNull();
    sheet.open(1956);
    expect($$('.tl-sheet-wars a').map(a => a.getAttribute('href'))).toEqual(['/conflits/suez']);
  });

  test('lien hangar : décennie de l\'année et filtre courant', () => {
    mount();
    sheet.open(1950);
    const link = $('.tl-sheet-body .tl-hangar-link');
    expect(link.getAttribute('href')).toBe('/hangar?decade=1950');
    expect(link.textContent).toContain('Les années 1950 dans le hangar');
    sheet.update(DECADES, WARS, { nation: 'URSS', type: 'Chasseur' });
    expect($('.tl-sheet-body .tl-hangar-link').getAttribute('href')).toBe('/hangar?decade=1950&country=URSS&type=Chasseur');
  });

  test('langue anglaise : titre et corps de l\'événement', () => {
    I18N.currentLang = 'en';
    mount();
    sheet.open(1950);
    expect(text('.tl-sheet-event-title')).toBe('Korea');
    expect(text('.tl-sheet-event-text')).toBe('First jet duels');
    expect($('.tl-sheet-wars a .tl-sheet-war-name').textContent).toBe('Korean War');
  });
});

describe('sheet : navigation entre années', () => {
  test('boutons précédent / suivant : années voisines non vides', () => {
    mount();
    sheet.open(1950);
    const prev = $('[data-sheet="prev"]');
    const next = $('[data-sheet="next"]');
    expect(prev.disabled).toBe(false);
    expect(prev.dataset.year).toBe('1946');
    expect(text('.tl-sheet-nav-year', prev)).toBe('1946');
    expect(next.dataset.year).toBe('1953');
    expect(text('.tl-sheet-nav-year', next)).toBe('1953');
    next.click();
    expect($('#tl-sheet').dataset.year).toBe('1953');
    prev.click();
    expect($('#tl-sheet').dataset.year).toBe('1950');
  });

  test('aux extrémités : bouton désactivé et vide', () => {
    mount();
    sheet.open(1946);
    expect($('[data-sheet="prev"]').disabled).toBe(true);
    expect($('[data-sheet="prev"]').dataset.year).toBe('');
    expect(text('.tl-sheet-nav-year', $('[data-sheet="prev"]'))).toBe('');
    sheet.open(1953);
    expect($('[data-sheet="next"]').disabled).toBe(true);
    // Clic forcé sur un bouton sans année : sans effet.
    $('[data-sheet="next"]').dispatchEvent(new window.MouseEvent('click'));
    expect($('#tl-sheet').dataset.year).toBe('1953');
  });

  test('flèches ←/→ du clavier', () => {
    const dlg = mount();
    sheet.open(1950);
    const press = (key, init = {}, target = dlg) => {
      const e = new window.KeyboardEvent('keydown', { key, bubbles: true, cancelable: true, ...init });
      target.dispatchEvent(e);
      return e;
    };
    expect(press('ArrowRight').defaultPrevented).toBe(true);
    expect(dlg.dataset.year).toBe('1953');
    expect(press('ArrowRight').defaultPrevented).toBe(false);
    expect(dlg.dataset.year).toBe('1953');
    expect(press('ArrowLeft').defaultPrevented).toBe(true);
    expect(dlg.dataset.year).toBe('1950');
    expect(press('Enter').defaultPrevented).toBe(false);
    expect(press('ArrowRight', { ctrlKey: true }).defaultPrevented).toBe(false);
    expect(press('ArrowRight', { altKey: true }).defaultPrevented).toBe(false);
    expect(press('ArrowRight', { metaKey: true }).defaultPrevented).toBe(false);
    expect(dlg.dataset.year).toBe('1950');
    const input = document.createElement('input');
    $('.tl-sheet-body').append(input);
    expect(press('ArrowRight', {}, input).defaultPrevented).toBe(false);
    expect(dlg.dataset.year).toBe('1950');
  });
});

describe('sheet : fermeture', () => {
  function openFrom(selector = '.tl-tick[data-year="1950"]') {
    const dlg = mount();
    const trigger = $(selector);
    trigger.click();
    return { dlg, trigger };
  }

  test('bouton fermer : sortie animée, puis fermeture réelle et focus rendu', () => {
    jest.useFakeTimers();
    const { dlg, trigger } = openFrom();
    $('.tl-sheet-close').click();
    expect(dlg.classList.contains('is-closing')).toBe(true);
    expect(dlg.hasAttribute('open')).toBe(true);
    jest.advanceTimersByTime(1000);
    expect(dlg.classList.contains('is-closing')).toBe(false);
    expect(dlg.hasAttribute('open')).toBe(false);
    expect(document.activeElement).toBe(trigger);
  });

  test('un second close() pendant la sortie est ignoré ; rouvrir l\'annule', () => {
    jest.useFakeTimers();
    const { dlg } = openFrom();
    const exit = jest.spyOn(motion, 'exit');
    sheet.close();
    sheet.close();
    expect(exit).toHaveBeenCalledTimes(1);
    expect(dlg.classList.contains('is-closing')).toBe(true);
    sheet.open(1946);
    expect(dlg.classList.contains('is-closing')).toBe(false);
    jest.advanceTimersByTime(1000);
    expect(dlg.hasAttribute('open')).toBe(true);
    expect(dlg.dataset.year).toBe('1946');
  });

  test('Échap (événement cancel) : annulé puis fermeture animée', () => {
    jest.useFakeTimers();
    const { dlg } = openFrom();
    const e = new window.Event('cancel', { cancelable: true });
    dlg.dispatchEvent(e);
    expect(e.defaultPrevented).toBe(true);
    expect(dlg.classList.contains('is-closing')).toBe(true);
    jest.advanceTimersByTime(1000);
    expect(dlg.hasAttribute('open')).toBe(false);
  });

  test('clic sur le voile ferme ; clic dans le panneau non', () => {
    jest.useFakeTimers();
    const { dlg } = openFrom();
    $('.tl-sheet-body').click();
    expect(dlg.classList.contains('is-closing')).toBe(false);
    dlg.click();
    expect(dlg.classList.contains('is-closing')).toBe(true);
    jest.advanceTimersByTime(1000);
    expect(dlg.hasAttribute('open')).toBe(false);
  });

  test('mouvement réduit : fermeture immédiate', () => {
    window.matchMedia = jest.fn(() => ({ matches: true }));
    const { dlg, trigger } = openFrom();
    sheet.close();
    expect(dlg.hasAttribute('open')).toBe(false);
    expect(document.activeElement).toBe(trigger);
    // Rouvrir ensuite reste possible.
    expect(sheet.open(1950)).toBe(true);
  });

  test('sans VH.motion : fermeture directe', () => {
    const { dlg } = openFrom();
    window.VH.motion = undefined;
    sheet.close();
    expect(dlg.hasAttribute('open')).toBe(false);
  });

  test('close() sans tiroir ouvert : sans effet', () => {
    const dlg = mount();
    sheet.close();
    expect(dlg.close).not.toHaveBeenCalled();
    expect(dlg.classList.contains('is-closing')).toBe(false);
  });

  test('fermeture sans rendre le focus : déclencheur retiré de la page, ou tiroir déjà fermé', () => {
    jest.useFakeTimers();
    const { dlg, trigger } = openFrom();
    trigger.remove();
    sheet.close();
    jest.advanceTimersByTime(1000);
    expect(dlg.hasAttribute('open')).toBe(false);
    // Tiroir fermé par ailleurs pendant la sortie : pas de second close().
    const again = mount();
    $('.tl-tick[data-year="1950"]').click();
    sheet.close();
    again.removeAttribute('open');
    jest.advanceTimersByTime(1000);
    expect(again.close).not.toHaveBeenCalled();
  });

  test('tiroir retiré de la page pendant la sortie : sans erreur', () => {
    jest.useFakeTimers();
    const { dlg } = openFrom();
    sheet.close();
    dlg.remove();
    expect(() => jest.advanceTimersByTime(1000)).not.toThrow();
  });
});

describe('sheet.update : changement de filtre ou de langue pendant l\'ouverture', () => {
  test('l\'année affichée est relue avec les nouvelles données', () => {
    const dlg = mount();
    sheet.open(1950);
    expect($$('.tl-chip')).toHaveLength(2);
    const l = { nation: 'URSS', type: null };
    const filtered = data.applyLens(DECADES, WARS, l);
    sheet.update(filtered.decades, filtered.wars, l);
    expect(dlg.dataset.year).toBe('1950');
    expect($$('.tl-chip')).toHaveLength(1);
    expect($('.tl-sheet-body .tl-hangar-link').getAttribute('href')).toContain('country=URSS');
    expect(dlg.hasAttribute('open')).toBe(true);
  });

  test('année disparue de la vue : le tiroir se ferme', () => {
    jest.useFakeTimers();
    const dlg = mount();
    sheet.open(1946);
    sheet.update([DECADES[1]], WARS, null);
    expect(dlg.classList.contains('is-closing')).toBe(true);
    jest.advanceTimersByTime(1000);
    expect(dlg.hasAttribute('open')).toBe(false);
  });

  test('pendant une sortie animée : pas de remplissage', () => {
    jest.useFakeTimers();
    const dlg = mount();
    sheet.open(1950);
    sheet.close();
    sheet.update([DECADES[1]], [], null);
    expect($$('.tl-sheet-wars')).toHaveLength(1);
    jest.advanceTimersByTime(1000);
    expect(dlg.hasAttribute('open')).toBe(false);
  });

  test('tiroir fermé : seules les données sont mises à jour', () => {
    const dlg = mount();
    sheet.update([DECADES[0]], [], null);
    expect(dlg.hasAttribute('open')).toBe(false);
    expect(sheet.open(1953)).toBe(false);
    expect(sheet.open(1946)).toBe(true);
  });

  test('util.currentYear sert de borne aux colonnes du tiroir', () => {
    jest.spyOn(util, 'currentYear').mockReturnValue(2000);
    const flat = sheet.flatten([{ decade: 2000, events: [], aircraft: [] }]);
    // Le module lit currentYear via util() : le simulacre s'applique.
    expect(flat.map(y => y.year)).toEqual([2000]);
  });
});
