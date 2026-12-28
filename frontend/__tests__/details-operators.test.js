/**
 * Tests DOM — frontend/js/details/operators.js : section « Pays utilisateurs ».
 */

const fs = require('fs');
const path = require('path');

const PAGE_HTML = fs.readFileSync(path.join(__dirname, '..', 'details.html'), 'utf8');
const FR = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'locales', 'fr.json'), 'utf8')).details;

const operator = (code, name, extra = {}) => ({
  code, name, status: 'active', year_start: null, year_end: null, note: null,
  source: 'https://en.wikipedia.org/wiki/Liste', ...extra,
});

let operators;
const section = () => document.getElementById('operators-section');
const groups = () => [...document.querySelectorAll('.operator-group')];

beforeEach(() => {
  jest.resetModules();
  const doc = new window.DOMParser().parseFromString(PAGE_HTML, 'text/html');
  document.body.replaceChildren(document.importNode(doc.getElementById('operators-section'), true));
  global.i18n = {
    currentLang: 'fr',
    t: (key, params = {}) => FR[key.replace('details.', '')].replace(/\{(\w+)\}/g, (_, k) => params[k]),
  };
  window.VH = {};
  global.escapeHtml = require('../js/utils').escapeHtml;
  require('../js/shared/html');
  require('../js/shared/alpha3');
  operators = require('../js/details/operators');
});

describe('section « Pays utilisateurs »', () => {
  test('masquée au départ, puis sans liste', () => {
    expect(section().classList.contains('hidden')).toBe(true);
    expect(operators.render(undefined)).toBe(0);
    expect(operators.render([])).toBe(0);
    expect(section().classList.contains('hidden')).toBe(true);
  });

  test('range les pays par statut, avec le total de chaque groupe', () => {
    const shown = operators.render([
      operator('FRA', 'France'),
      operator('IRQ', 'Irak', { status: 'retired' }),
      operator('IND', 'Inde'),
      operator('LBY', 'Libye', { status: null }),
    ]);
    expect(shown).toBe(4);
    expect(section().classList.contains('hidden')).toBe(false);
    expect(groups().map((g) => g.dataset.status)).toEqual(['active', 'retired', 'unknown']);
    expect(groups()[0].querySelector('h3').textContent.trim()).toBe('En service 2');
    expect([...groups()[0].querySelectorAll('.operator-name')].map((n) => n.textContent)).toEqual(['France', 'Inde']);
  });

  test('un groupe sans pays n’apparaît pas', () => {
    operators.render([operator('FRA', 'France')]);
    expect(groups()).toHaveLength(1);
  });

  test('drapeau décoratif, tiré du code du pays ; case vide si le code est inconnu', () => {
    operators.render([operator('FRA', 'France'), operator('XXX', 'Inconnu')]);
    const flags = document.querySelectorAll('.operator-flag');
    expect(flags[0].getAttribute('src')).toBe('/assets/flags/fr.png');
    expect(flags[0].getAttribute('alt')).toBe('');
    expect(flags[1].tagName).toBe('SPAN');
  });

  test.each([
    [{ status: 'retired', year_start: 1965, year_end: 2003 }, '1965 – 2003'],
    [{ status: 'retired', year_start: 1965, year_end: 1965 }, '1965'],
    [{ status: 'active', year_start: 1979 }, 'depuis 1979'],
    [{ status: 'retired', year_start: 1965 }, 'dès 1965'],
    [{ status: null, year_start: 1965 }, 'dès 1965'],
    [{ status: 'retired', year_end: 2003 }, 'jusqu’en 2003'],
    [{ status: 'active' }, ''],
  ])('années : %j → « %s »', (years, label) => {
    expect(operators.yearsLabel(years)).toBe(label);
  });

  test('ni années ni note : seul le nom est écrit', () => {
    operators.render([operator('FRA', 'France')]);
    expect(document.querySelector('.operator-years')).toBeNull();
    expect(document.querySelector('.operator-note')).toBeNull();
  });

  test('note affichée et texte échappé', () => {
    operators.render([operator('DEU', '<b>Allemagne</b>', { note: 'Marine <i>seulement</i>' })]);
    expect(document.querySelector('.operator-name').textContent).toBe('<b>Allemagne</b>');
    expect(document.querySelector('.operator-note').textContent).toBe('Marine <i>seulement</i>');
  });

  test('sources : une entrée par page, numérotée quand un site revient', () => {
    operators.render([
      operator('FRA', 'France', { source: 'https://www.nato.int/a' }),
      operator('IND', 'Inde', { source: 'https://www.nato.int/b' }),
      operator('EGY', 'Égypte', { source: 'https://www.nato.int/a' }),
      operator('GRC', 'Grèce', { source: 'https://www.haf.gr/x' }),
    ]);
    const links = [...document.querySelectorAll('.operator-sources a')];
    expect(links.map((a) => a.textContent)).toEqual(['nato.int', 'nato.int 2', 'haf.gr']);
    expect(links.every((a) => a.rel === 'noopener noreferrer')).toBe(true);
  });

  test('page sans la section : ne fait rien', () => {
    document.body.replaceChildren();
    expect(operators.render([operator('FRA', 'France')])).toBe(0);
  });
});
