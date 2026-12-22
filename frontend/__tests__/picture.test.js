/**
 * Tests unitaires — frontend/js/shared/picture.js
 *
 * Le module s'attache à window.VH.shared.picture (pas d'export CommonJS) :
 * on le charge pour son effet de bord puis on lit l'objet global.
 */
require('../js/shared/picture');

const { getSources, getThumbSources } = window.VH.shared.picture;
// Les générateurs renvoient un fragment VH.html : on en lit le texte.
const pictureHtml = (...args) => String(window.VH.shared.picture.pictureHtml(...args));
const thumbHtml = (...args) => String(window.VH.shared.picture.thumbHtml(...args));

describe('getSources', () => {
  test('dérive les jumeaux AVIF et WebP d\'un asset local', () => {
    expect(getSources('/assets/airplanes/rafale.jpg')).toEqual({
      avif: '/assets/airplanes/rafale.avif?v=1',
      avifMedium: '/assets/airplanes/m800/rafale.avif?v=1',
      webp: '/assets/airplanes/rafale.webp?v=1',
      fallback: '/assets/airplanes/rafale.jpg?v=1',
    });
  });

  test('null pour une URL externe ou vide', () => {
    expect(getSources('https://example.com/a.jpg')).toBeNull();
    expect(getSources('')).toBeNull();
    expect(getSources(null)).toBeNull();
  });
});

describe('getThumbSources', () => {
  test('pointe AVIF et WebP sur thumbs/, garde la photo pleine en repli', () => {
    expect(getThumbSources('/assets/airplanes/mig17.jpg')).toEqual({
      avif: '/assets/airplanes/thumbs/mig17.avif?v=1',
      webp: '/assets/airplanes/thumbs/mig17.webp?v=1',
      fallback: '/assets/airplanes/mig17.jpg?v=1',
    });
  });

  test('gère une extension en majuscules et un PNG', () => {
    expect(getThumbSources('/assets/airplanes/x-15.PNG').avif).toBe('/assets/airplanes/thumbs/x-15.avif?v=1');
  });

  test('null pour une URL non convertible', () => {
    expect(getThumbSources('https://example.com/a.jpg')).toBeNull();
    expect(getThumbSources(undefined)).toBeNull();
  });
});

describe('thumbHtml', () => {
  test('émet un <picture> dont les sources sont les vignettes', () => {
    const html = thumbHtml('/assets/airplanes/rafale.jpg', { alt: 'Rafale', loading: 'lazy' });
    expect(html).toContain('srcset="/assets/airplanes/thumbs/rafale.avif?v=1"');
    expect(html).toContain('srcset="/assets/airplanes/thumbs/rafale.webp?v=1"');
    expect(html).toContain('src="/assets/airplanes/rafale.jpg?v=1"');
    expect(html).toContain('alt="Rafale"');
    expect(html).toContain('loading="lazy"');
  });

  test('retombe sur un <img> simple pour une URL externe', () => {
    expect(thumbHtml('https://example.com/a.jpg', { alt: '' })).toBe('<img src="https://example.com/a.jpg" alt="">');
  });

  test('échappe les attributs', () => {
    expect(thumbHtml('/assets/airplanes/a.jpg?v=1', { alt: '"><script>' })).not.toContain('<script>');
  });
});

describe('pictureHtml (inchangé par la factorisation)', () => {
  test('sources pleine taille, AVIF en 800 px et pleine taille (PERF-001)', () => {
    const html = pictureHtml('/assets/airplanes/rafale.jpg', { alt: '' });
    expect(html).toContain('srcset="/assets/airplanes/m800/rafale.avif?v=1 800w, /assets/airplanes/rafale.avif?v=1 1600w" sizes="100vw"');
    expect(html).toContain('<source type="image/webp" srcset="/assets/airplanes/rafale.webp?v=1">');
    expect(html).not.toContain('thumbs/');
  });

  test('sizes porté par la source AVIF, jamais par l’<img>', () => {
    const html = pictureHtml('/assets/airplanes/rafale.jpg', { alt: '', sizes: '400px' });
    expect(html).toContain('sizes="400px"');
    expect(html).not.toMatch(/<img[^>]*sizes=/);
  });
});

describe('?v= propre à chaque photo (PERF-003)', () => {
  afterEach(() => { delete window.VH.shared.photoRevisions; });

  test('photo remplacée : son empreinte sur toutes ses déclinaisons, les autres gardent 1', () => {
    window.VH.shared.photoRevisions = { rafale: '3fa94c1b' };
    expect(getSources('/assets/airplanes/rafale.jpg')).toEqual({
      avif: '/assets/airplanes/rafale.avif?v=3fa94c1b',
      avifMedium: '/assets/airplanes/m800/rafale.avif?v=3fa94c1b',
      webp: '/assets/airplanes/rafale.webp?v=3fa94c1b',
      fallback: '/assets/airplanes/rafale.jpg?v=3fa94c1b',
    });
    expect(getThumbSources('/assets/airplanes/rafale.jpg').avif).toBe('/assets/airplanes/thumbs/rafale.avif?v=3fa94c1b');
    expect(getSources('/assets/airplanes/mig17.jpg').avif).toBe('/assets/airplanes/mig17.avif?v=1');
  });

  test('la version du site ne change plus l\'adresse d\'une photo', () => {
    window.APP_VERSION = '9.9.9';
    expect(getSources('/assets/airplanes/rafale.jpg').avif).toBe('/assets/airplanes/rafale.avif?v=1');
    delete window.APP_VERSION;
  });

  test('adresse déjà paramétrée, vide ou d\'un autre dossier : inchangée', () => {
    const { withRevision } = window.VH.shared.picture;
    for (const url of ['/assets/airplanes/a.jpg?x=1', '/a.jpg', '', null]) expect(withRevision(url)).toBe(url);
  });
});

describe('applySourcesTo', () => {
  function mountPicture(avif = '') {
    document.body.innerHTML = `<picture><source type="image/avif" srcset="${avif}"><source type="image/webp" srcset=""><img id="i" src="data:,"></picture>`;
    return document.getElementById('i');
  }

  test('PERF-002 : pose les srcset AVIF / WebP dans un <picture>', () => {
    const img = mountPicture();
    window.VH.shared.picture.applySourcesTo(img, '/assets/airplanes/rafale.jpg');
    expect(document.querySelector('source[type="image/avif"]').getAttribute('srcset')).toBe('/assets/airplanes/rafale.avif?v=1');
    expect(document.querySelector('source[type="image/webp"]').getAttribute('srcset')).toBe('/assets/airplanes/rafale.webp?v=1');
    expect(img.getAttribute('src')).toBe('/assets/airplanes/rafale.jpg?v=1');
  });

  test('même photo déjà posée (rendu serveur, autre version) : rien n\'est retéléchargé', () => {
    const img = mountPicture('/assets/airplanes/rafale.avif?v=1.0.0');
    window.VH.shared.picture.applySourcesTo(img, '/assets/airplanes/rafale.jpg');
    expect(document.querySelector('source[type="image/avif"]').getAttribute('srcset')).toBe('/assets/airplanes/rafale.avif?v=1.0.0');
    expect(img.getAttribute('src')).toBe('data:,');
  });

  test('URL externe : srcset retirés, src direct', () => {
    const img = mountPicture('/assets/airplanes/rafale.avif');
    window.VH.shared.picture.applySourcesTo(img, 'https://example.com/a.jpg');
    expect(document.querySelector('source[type="image/avif"]').hasAttribute('srcset')).toBe(false);
    expect(img.getAttribute('src')).toBe('https://example.com/a.jpg');
  });
});

describe('attributs on* ignorés (CSP : aucun gestionnaire en ligne)', () => {
  test('onerror / onload ne sont jamais émis', () => {
    const html = pictureHtml('/assets/airplanes/rafale.jpg', { alt: '', onerror: 'alert(1)', OnLoad: 'x' });
    expect(html).not.toMatch(/onerror|onload/i);
    expect(thumbHtml('https://example.com/a.jpg', { alt: '', onerror: 'x' })).toBe('<img src="https://example.com/a.jpg" alt="">');
  });
});
