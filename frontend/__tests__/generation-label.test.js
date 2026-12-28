/**
 * Tests — shared/generation-label.js : nom d'une génération dans la langue
 * affichée. Les cartes et les filtres écrivaient « 4e Gén » en anglais aussi.
 */
const { label, badge, text } = require('../js/shared/generation-label');

afterEach(() => { delete window.i18n; });

test('français, ou langue inconnue : libellé et pastille', () => {
  expect(label(4)).toBe('4e Génération');
  window.i18n = { currentLang: 'fr' };
  expect(label('2')).toBe('2e Génération');
  expect(badge(4)).toBe('4e Gén');
  expect(text(4)).toBe('4e génération');
});

test('français : la première s\'écrit « 1re »', () => {
  expect(label(1)).toBe('1re Génération');
  expect(badge('1')).toBe('1re Gén');
  expect(text(1)).toBe('1re génération');
});

test('anglais : suffixe ordinal', () => {
  window.i18n = { currentLang: 'en' };
  expect([1, 2, 3, 4, 5].map(label)).toEqual([
    '1st generation', '2nd generation', '3rd generation', '4th generation', '5th generation',
  ]);
  expect(badge(3)).toBe('3rd gen');
  expect(text(1)).toBe('1st generation');
});
