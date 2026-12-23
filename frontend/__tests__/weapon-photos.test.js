/**
 * Photos des armes (scripts/weapon-photos.js) : fichiers, index versionné et
 * cadre de recadrage. Un <source> qui répond 404 laisserait un cadre vide.
 */
const fs = require('fs');
const path = require('path');
const { cropBox, revision, lostWeapons, entry } = require('../../scripts/weapon-photos');

const DIR = path.join(__dirname, '..', 'assets', 'weapons');
const index = require('../../tools/lots/armement/photos.json');
const slugify = require('../../backend/utils/url').slugify;
const files = new Set(fs.readdirSync(DIR));

test('chaque photo a ses quatre fichiers, et aucun fichier n’est orphelin', () => {
  const expected = Object.keys(index).flatMap((name) =>
    ['.jpg', '.avif', '-640.avif', '-640.webp'].map((suffix) => slugify(name) + suffix));
  expect(expected.filter((f) => !files.has(f))).toEqual([]);
  expect([...files].filter((f) => !expected.includes(f))).toEqual([]);
});

test('licence libre, source Wikimedia Commons, auteur cité quand la licence l’exige', () => {
  const wrong = Object.entries(index).filter(([, p]) =>
    !/^(Public domain|CC0|CC BY(-SA)? \d\.\d( [a-z]{2,3})?|No restrictions)/i.test(p.licence)
    || !p.source.startsWith('https://commons.wikimedia.org/')
    || (/^CC BY/i.test(p.licence) && !p.credit));
  expect(wrong).toEqual([]);
});

test('photos assez grandes : 640 px de large au moins', () => {
  expect(Object.entries(index).filter(([, p]) => p.width < 640).map(([n]) => n)).toEqual([]);
});

test('empreinte de l’adresse : celle des quatre fichiers publiés', () => {
  expect(Object.entries(index).filter(([n, p]) => revision(DIR, slugify(n)) !== p.rev).map(([n]) => n)).toEqual([]);
});

test('une arme hors du filtre garde son ancienne entrée, auteur compris', async () => {
  const old = { rev: 'a', key: 'b', credit: 'Ancien' };
  const choice = { arme: 'X', credit: 'Nouveau', licence: 'CC0', source: 's' };
  await expect(entry('x', choice, old, { only: 'autre', force: true })).resolves.toBe(old);
});

test('armes qui perdraient leur photo', () => {
  expect(lostWeapons({ A: {}, B: {} }, { a: { arme: 'A' } })).toEqual(['B']);
});

describe('cropBox', () => {
  test('fractions en pixels, bornées à l’image', () => {
    expect(cropBox([0.1, 0.2, 0.9, 0.7], 1000, 500)).toEqual({ left: 100, top: 100, width: 800, height: 250 });
    expect(cropBox([-1, 0, 2, 1], 1000, 500)).toEqual({ left: 0, top: 0, width: 1000, height: 500 });
  });

  test('sans cadre : image entière ; cadre vide refusé', () => {
    expect(cropBox(null, 10, 10)).toBeNull();
    expect(() => cropBox([0.5, 0.5, 0.5, 0.6], 100, 100)).toThrow('cadre vide');
  });
});
