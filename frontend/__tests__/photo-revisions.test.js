/**
 * Tests — empreinte des photos : scripts/photo-revisions.js (build), le module
 * généré js/shared/photo-revisions.js, et la même règle côté serveur
 * (backend/utils/photo-url.js) et côté navigateur (js/shared/picture.js).
 */
const fs = require('fs');
const os = require('os');
const path = require('path');
const { hashPhotos, compare, clientSource } = require('../../scripts/photo-revisions');
const { photoRevision, photoSources } = require('../../backend/utils/photo-url');

function photoFolder(files) {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'vh-photos-'));
  for (const [rel, content] of Object.entries(files)) {
    fs.mkdirSync(path.dirname(path.join(dir, rel)), { recursive: true });
    fs.writeFileSync(path.join(dir, rel), content);
  }
  return dir;
}

describe('hashPhotos', () => {
  const files = { 'rafale.jpg': 'A', 'rafale.avif': 'B', 'm800/rafale.avif': 'C', 'thumbs/rafale.webp': 'D', 'f22.png': 'E', 'notes.txt': 'x' };

  test('une empreinte par photo, déclinaisons comprises, fichiers étrangers ignorés', () => {
    const hashes = hashPhotos(photoFolder(files));
    expect(Object.keys(hashes)).toEqual(['f22', 'rafale']);
    expect(hashes.rafale).toMatch(/^[0-9a-f]{8}$/);
    expect(hashPhotos(photoFolder(files))).toEqual(hashes);
  });

  test('remplacer une seule déclinaison change l\'empreinte de cette photo seulement', () => {
    const before = hashPhotos(photoFolder(files));
    const after = hashPhotos(photoFolder({ ...files, 'thumbs/rafale.webp': 'D2' }));
    expect(after.rafale).not.toBe(before.rafale);
    expect(after.f22).toBe(before.f22);
  });
});

describe('compare', () => {
  test('photo inchangée, remplacée, nouvelle, supprimée', () => {
    const { baseline, revisions } = compare({ a: '1', b: '9', c: '3' }, { a: '1', b: '2', old: '7' });
    expect(baseline).toEqual({ a: '1', b: '2', c: '3' });
    expect(revisions).toEqual({ b: '9' });
  });

  test('photo revenue à son contenu d\'origine : plus de révision', () => {
    expect(compare({ b: '2' }, { b: '2' }).revisions).toEqual({});
  });
});

describe('module généré', () => {
  test('identique aux révisions lues par le serveur', () => {
    const revisions = require('../../backend/utils/photo-revisions.json');
    require('../js/shared/photo-revisions');
    expect(window.VH.shared.photoRevisions).toEqual(revisions);
    const file = fs.readFileSync(path.join(__dirname, '../js/shared/photo-revisions.js'), 'utf8').replace(/\r\n/g, '\n');
    expect(file).toBe(clientSource(revisions));
  });
});

describe('même adresse côté serveur et côté navigateur', () => {
  require('../js/shared/picture');
  const { getSources, getThumbSources } = window.VH.shared.picture;
  const original = window.VH.shared.photoRevisions;
  afterEach(() => { window.VH.shared.photoRevisions = original; });

  test.each([
    ['inchangée', {}, '1'],
    ['remplacée', { rafale: '3fa94c1b' }, '3fa94c1b'],
  ])('photo %s', (_label, revisions, v) => {
    window.VH.shared.photoRevisions = revisions;
    const url = '/assets/airplanes/rafale.jpg';
    const server = photoSources(url, revisions);
    const client = getSources(url);
    const thumbs = getThumbSources(url);
    expect(server.avif).toBe(`/assets/airplanes/rafale.avif?v=${v}`);
    expect([client.avif, client.avifMedium, client.webp, client.fallback, thumbs.avif, thumbs.webp])
      .toEqual([server.avif, server.avifMedium, server.webp, server.img, server.thumbAvif, server.thumbWebp]);
  });

  test('photo distante, absente ou déjà paramétrée : rien', () => {
    for (const url of ['https://example.com/a.jpg', null, '', '/assets/airplanes/a.jpg?v=2']) expect(photoSources(url)).toBeNull();
    expect(photoRevision('constructor', {})).toBe('1');
  });
});
