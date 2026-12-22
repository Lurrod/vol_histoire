/**
 * Tests — frise : la piste écrite par le serveur (backend/utils/timeline-ssr.js)
 * est celle que le navigateur écrirait (js/timeline/render.js), élément pour
 * élément. C'est la condition pour que la page la garde au lieu de la
 * reconstruire : un écart ferait sauter la page ou perdrait un contenu.
 */
const LOCALES = { fr: require('../locales/fr.json'), en: require('../locales/en.json') };
const I18N = {
  currentLang: 'fr',
  isLoaded: true,
  t(key, params = {}) {
    const raw = key.split('.').reduce((o, k) => (o == null ? o : o[k]), LOCALES[this.currentLang]);
    if (typeof raw !== 'string') return key;
    return raw.replace(/\{(\w+)\}/g, (m, name) => (name in params ? params[name] : m));
  },
};
window.i18n = I18N;
global.i18n = I18N;
window.VH = {};
require('./helpers/app-shared');
global.escapeHtml = require('../js/utils').escapeHtml;
require('../js/shared/html');
require('../js/shared/photo-revisions');
require('../js/shared/picture');
window.VH.shared.buildDetailsPath = require('../../backend/utils/url').buildDetailsPath;
require('../js/timeline/util');
require('../js/timeline/era');
require('../js/timeline/data');
const render = require('../js/timeline/render');
const ssr = require('../../backend/utils/timeline-ssr');

const END_YEAR = new Date().getFullYear();

const plane = (id, year, extra = {}) => ({
  id, name: `Avion ${id}`, name_en: `Plane ${id}`, image_url: `/assets/airplanes/a${id}.jpg`, year,
  year_source: 'service', status: 'En service', units_built: id * 10,
  country_name: 'États-Unis', country_name_en: 'United States', ...extra,
});

const DECADES = [
  { decade: 1940, events: [], aircraft: [plane(1, 1942), plane(2, 1947, { year_source: 'first_flight', status: 'Retiré' })] },
  {
    decade: 1950,
    events: [
      { kind: 'war', title_fr: 'Corée <duel>', title_en: 'Korea "duel"', body_fr: 'Texte & récit', body_en: 'Text', event_date: '1950-06-25',
        quote_author_fr: 'Un pilote', quote_author_en: 'A pilot', airplane: { id: 12, name: 'Avion 12' } },
      { title_fr: 'Sans genre', title_en: 'No kind', body_fr: '', body_en: '', event_date: '1953-01-01' },
    ],
    aircraft: [
      // Onze appareils la même année : huit en photo, les autres en <noscript>.
      ...Array.from({ length: 11 }, (_, i) => plane(10 + i, 1950)),
      plane(30, 1955, { image_url: null, year_source: 'first_flight', status: 'Annulé' }),
      plane(31, 1956, { image_url: 'https://example.com/x.jpg', year_source: 'first_flight', status: 'En développement', country_name_en: null }),
    ],
  },
];
const WARS = [
  { slug: 'suez', name: 'Crise de Suez', name_en: 'Suez Crisis', start_year: 1956, end_year: 1956, era_decade: 1950 },
  { slug: 'coree', name: 'Guerre de Corée', name_en: 'Korean War', start_year: 1950, end_year: 1953, era_decade: 1950 },
  { slug: 'encours', name: 'En cours', name_en: null, start_year: 1959, end_year: null, era_decade: 1950 },
];

/** Arbre comparable : sans blancs, ni marques propres au rendu serveur. */
function outline(node) {
  if (node.nodeType === window.Node.TEXT_NODE) return node.textContent.replace(/\s+/g, ' ').trim();
  if (node.nodeName === 'NOSCRIPT') return '';
  const attrs = Array.from(node.attributes)
    .filter((a) => a.name !== 'data-lang')
    .map((a) => `${a.name}="${a.value.replace(' tl-chapter--ssr', '')}"`)
    .sort();
  const children = Array.from(node.childNodes).map(outline).filter(Boolean);
  return `<${[node.nodeName.toLowerCase(), ...attrs].join(' ')}>\n${children.join('\n')}\n</>`;
}

const root = () => document.getElementById('tl-chapters');
function mountServer(lang, decades = DECADES) {
  document.body.innerHTML = '<div id="tl-chapters"></div>';
  root().innerHTML = ssr.renderChaptersHtml({ decades, wars: WARS }, lang, END_YEAR);
}

beforeEach(() => { I18N.currentLang = 'fr'; });

test.each(['fr', 'en'])('même piste côté serveur et côté navigateur (%s)', (lang) => {
  I18N.currentLang = lang;
  mountServer(lang);
  const server = Array.from(root().children).map(outline);
  root().innerHTML = '';
  root().innerHTML = window.VH.html`${DECADES.map((b, i) => render.renderChapter(b, i, WARS, null))}`;
  const client = Array.from(root().children).map(outline);
  expect(client).toEqual(server);
  expect(server.join('')).toContain('tl-plane-img');
});

describe('renderChapters : piste du serveur gardée', () => {
  const kept = (decades = DECADES, lens = null) => {
    const before = root().firstElementChild;
    render.renderChapters(decades, WARS, lens);
    return root().firstElementChild === before;
  };

  test('même langue, mêmes données, sans filtre : gardée, bandes et densité ajoutées', () => {
    mountServer('fr');
    expect(kept()).toBe(true);
    expect(document.querySelectorAll('#tl-wars')).toHaveLength(1);
    expect(document.getElementById('y-1950').style.getPropertyValue('--d')).toBe('1.000');
    expect(kept()).toBe(true); // second dessin : liste des bandes non doublée
    expect(document.querySelectorAll('#tl-wars')).toHaveLength(1);
  });

  test('langue changée, filtre actif ou données plus récentes : reconstruite', () => {
    mountServer('fr');
    I18N.currentLang = 'en';
    expect(kept()).toBe(false);
    I18N.currentLang = 'fr';
    mountServer('fr');
    expect(kept(DECADES, { nation: 'France', type: null })).toBe(false);
    mountServer('fr');
    const more = [DECADES[0], { ...DECADES[1], aircraft: [...DECADES[1].aircraft, plane(40, 1957)] }];
    expect(kept(more)).toBe(false);
  });
});
