/**
 * Tests — VH.home.wall (js/home/wall.js) : mur de photos en trois rangées
 * doublées, crédits, licences, masquage sans assez de photos.
 */

function photos(n) {
  return Array.from({ length: n }, (_, i) => ({
    name: 'Avion ' + (i + 1),
    path: '/details/avion-' + (i + 1),
    image_url: '/assets/airplanes/avion-' + (i + 1) + '.jpg',
    image_credit: 'Auteur ' + (i + 1),
    image_licence: 'CC BY-SA 4.0',
  }));
}

let wall;

function boot({ withPicture = true } = {}) {
  jest.resetModules();
  document.body.innerHTML = '<section id="sec"><div id="lp-wall"></div></section>';
  window.i18n = { currentLang: 'fr', isLoaded: true, t: (key) => key };
  window.VH = {};
  if (withPicture) {
    window.VH.shared = {
      picture: {
        getSources: (url) => ({
          avifMedium: url.replace('.jpg', '-800.avif'),
          avif: url.replace('.jpg', '.avif'),
          webp: url.replace('.jpg', '.webp'),
          fallback: url,
        }),
      },
    };
  }
  require('../js/home/home-data');
  wall = require('../js/home/wall');
}

afterEach(() => { delete window.i18n; });

describe('wall — découpage', () => {
  test('split : trois rangées, la dernière plus courte', () => {
    boot();
    expect(wall.split(photos(7)).map((r) => r.length)).toEqual([3, 3, 1]);
    expect(wall.split(photos(9)).map((r) => r.length)).toEqual([3, 3, 3]);
    expect(wall.split(photos(3)).map((r) => r.length)).toEqual([1, 1, 1]);
  });

  test('licence : domaine public traduit, le reste tel quel', () => {
    boot();
    expect(wall.licence('Public Domain')).toBe('home.lp.public_domain');
    expect(wall.licence('  public domain ')).toBe('home.lp.public_domain');
    expect(wall.licence('CC BY 2.0')).toBe('CC BY 2.0');
  });
});

describe('wall — rendu', () => {
  test('trois rangées en sens alternés', () => {
    boot();
    wall.render(photos(9));
    const rows = document.querySelectorAll('.lp-wall__row');
    expect(rows).toHaveLength(3);
    expect(Array.from(rows).map((r) => r.dataset.dir)).toEqual(['fwd', 'rev', 'fwd']);
  });

  test('chaque rangée est doublée : copie masquée aux lecteurs d\'écran, hors tabulation', () => {
    boot();
    wall.render(photos(9));
    const items = document.querySelectorAll('.lp-wall__row')[0].querySelectorAll('li');
    expect(items).toHaveLength(6);
    expect(items[0].hasAttribute('aria-hidden')).toBe(false);
    expect(items[0].querySelector('a').tabIndex).toBe(0);
    expect(items[0].querySelector('img').alt).toBe('Avion 1');
    expect(items[3].getAttribute('aria-hidden')).toBe('true');
    expect(items[3].querySelector('a').tabIndex).toBe(-1);
    expect(items[3].querySelector('img').alt).toBe('');
  });

  test('lien, nom et crédit de chaque tuile', () => {
    boot();
    wall.render(photos(3));
    const first = document.querySelector('.lp-wall__item');
    expect(first.getAttribute('href')).toBe('/details/avion-1');
    expect(first.querySelector('.lp-wall__name').textContent).toBe('Avion 1');
    expect(first.querySelector('.lp-wall__credit').textContent).toBe('Auteur 1 · CC BY-SA 4.0');
  });

  test('domaine public traduit dans le crédit', () => {
    boot();
    const list = photos(3);
    list[0].image_licence = 'Public domain';
    wall.render(list);
    expect(document.querySelector('.lp-wall__credit').textContent).toBe('Auteur 1 · home.lp.public_domain');
  });

  test('<picture> AVIF 800 / 1600 px, WebP, puis image de repli paresseuse', () => {
    boot();
    wall.render(photos(3));
    const pic = document.querySelector('picture');
    const [avif, webp] = pic.querySelectorAll('source');
    expect(avif.type).toBe('image/avif');
    expect(avif.getAttribute('srcset')).toBe('/assets/airplanes/avion-1-800.avif 800w, /assets/airplanes/avion-1.avif 1600w');
    expect(avif.getAttribute('sizes')).toContain('13rem');
    expect(webp.type).toBe('image/webp');
    expect(webp.getAttribute('srcset')).toBe('/assets/airplanes/avion-1.webp');
    const img = pic.querySelector('img');
    expect(img.getAttribute('src')).toBe('/assets/airplanes/avion-1.jpg');
    expect(img.loading).toBe('lazy');
    expect(img.decoding).toBe('async');
    expect(img.width).toBe(480);
    expect(img.height).toBe(320);
  });

  test('sans l\'aide VH.shared.picture : image seule, URL d\'origine', () => {
    boot({ withPicture: false });
    wall.render(photos(3));
    const pic = document.querySelector('picture');
    expect(pic.querySelectorAll('source')).toHaveLength(0);
    expect(pic.querySelector('img').getAttribute('src')).toBe('/assets/airplanes/avion-1.jpg');
  });

  test('aide présente mais sans variantes pour cette URL : repli sur l\'image', () => {
    boot();
    window.VH.shared.picture.getSources = () => null;
    wall.render(photos(3));
    expect(document.querySelectorAll('picture source')).toHaveLength(0);
    expect(document.querySelector('picture img').getAttribute('src')).toBe('/assets/airplanes/avion-1.jpg');
  });

  test('un nom hostile reste du texte', () => {
    boot();
    const list = photos(3);
    list[0].name = '<img src=x onerror=alert(1)>';
    wall.render(list);
    expect(document.querySelector('.lp-wall__name').textContent).toBe('<img src=x onerror=alert(1)>');
    expect(document.querySelectorAll('.lp-wall__name img')).toHaveLength(0);
  });

  test('re-rendu : remplace le contenu au lieu de l\'empiler', () => {
    boot();
    wall.render(photos(9));
    wall.render(photos(3));
    expect(document.querySelectorAll('.lp-wall__row')).toHaveLength(3);
    expect(document.querySelectorAll('.lp-wall__row')[0].querySelectorAll('li')).toHaveLength(2);
  });
});

describe('wall — données insuffisantes', () => {
  test('moins de trois photos ou pas de liste : section masquée', () => {
    boot();
    wall.render(photos(2));
    expect(document.getElementById('sec').hidden).toBe(true);
    boot();
    wall.render(undefined);
    expect(document.getElementById('sec').hidden).toBe(true);
    expect(document.getElementById('lp-wall').children).toHaveLength(0);
  });

  test('hôte absent : ne plante pas', () => {
    boot();
    document.getElementById('lp-wall').remove();
    expect(() => wall.render(photos(9))).not.toThrow();
  });

  test('hôte hors de toute <section> : ne plante pas', () => {
    boot();
    document.body.innerHTML = '<div id="lp-wall"></div>';
    expect(() => wall.render([])).not.toThrow();
  });
});
