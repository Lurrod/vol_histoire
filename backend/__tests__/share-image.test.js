/**
 * Image de partage des fiches : dessin (utils/share-card.js), adresse et file
 * d'attente (utils/share-image.js), route /partage (routes/share-image.js).
 */
const fs = require('fs');
const path = require('path');
const express = require('express');
const request = require('supertest');

jest.mock('../logger', () => ({ warn: jest.fn(), info: jest.fn(), error: jest.fn() }));

const card = require('../utils/share-card');
const { createShareImages, shareImagePath, fingerprint, localPhoto, cardData } = require('../utils/share-image');
const createShareImageRouter = require('../routes/share-image');

const PHOTOS = path.join(__dirname, '../../frontend/assets/airplanes');
const PHOTO = fs.readdirSync(PHOTOS).find((f) => f.endsWith('.jpg'));
const RAFALE = {
  id: 30, name: 'Rafale', name_en: null, country_name: 'États-Unis', country_name_en: 'United States',
  date_operationel: '2001-05-18', date_first_fly: '1986-07-04',
  image_url: `/assets/airplanes/${PHOTO}`, image_credit: 'Jane <b>Doe</b>', image_licence: 'CC BY 2.0',
};

describe('dessin', () => {
  test('image JPEG de 1200 × 630 à partir de la vraie photo', async () => {
    const buf = await card.renderCard(path.join(PHOTOS, PHOTO), cardData(RAFALE, 'fr'));
    const meta = await require('sharp')(buf).metadata();
    expect(meta).toMatchObject({ format: 'jpeg', width: card.WIDTH, height: card.HEIGHT });
    expect(buf.length).toBeLessThan(300 * 1024);
  });

  test('nom court sur une ligne en grand, nom long sur deux, démesuré coupé', () => {
    expect(card.layoutName('Rafale')).toEqual({ size: 104, lines: ['Rafale'] });
    const long = card.layoutName('Lockheed Martin RQ-170 Sentinel de reconnaissance furtive');
    expect(long.lines).toHaveLength(2);
    const huge = card.layoutName('Appareil '.repeat(40).trim());
    expect(huge.lines).toHaveLength(1);
    expect(huge.lines[0].endsWith('…')).toBe(true);
    [long, huge].forEach(({ size, lines }) => lines.forEach((l) => expect(card.textWidth(l, 700, size)).toBeLessThanOrEqual(1088)));
  });

  test('crédit : balises retirées, langue, alphabet absent renvoyé à la fiche', () => {
    expect(card.creditLine({ credit: 'Jane <b>Doe</b>', licence: 'CC0', lang: 'en' })).toBe('Photo: Jane Doe / CC0');
    expect(card.creditLine({ credit: '航空', licence: 'CC BY', lang: 'fr' })).toBe('Photo\u00a0: auteur cité sur la fiche / CC BY');
    expect(card.creditLine({ credit: '', licence: '' })).toBe('');
  });

  test('aucun texte de la base n’entre tel quel dans le SVG', () => {
    const svg = card.buildOverlay({ name: '</svg><script>x</script>', country: '"&<', year: 2001, lang: 'fr' });
    expect(svg).not.toContain('script');
    expect(svg.match(/<\/svg>/g)).toHaveLength(1);
    expect(card.buildOverlay({ name: 'X' })).not.toContain('NaN');
  });
});

describe('adresse', () => {
  test('empreinte stable, différente si le nom, la langue ou le crédit change', () => {
    const base = fingerprint(RAFALE, 'fr');
    expect(fingerprint({ ...RAFALE }, 'fr')).toBe(base);
    expect(fingerprint(RAFALE, 'en')).not.toBe(base);
    expect(fingerprint({ ...RAFALE, name: 'Rafale M' }, 'fr')).not.toBe(base);
    expect(fingerprint({ ...RAFALE, image_credit: 'Autre' }, 'fr')).not.toBe(base);
    expect(shareImagePath(RAFALE, 'en')).toMatch(/^\/partage\/rafale-30\.jpg\?lang=en&v=[0-9a-f]{10}$/);
  });

  test.each([[null], ['https://ailleurs.test/a.jpg'], ['/assets/airplanes/../../.env'], ['/assets/airplanes/a..b.jpg'], ['/assets/airplanes/a.svg']])('%p : pas de photo locale', (url) => {
    expect(localPhoto(url)).toBeNull();
    expect(shareImagePath({ ...RAFALE, image_url: url }, 'fr')).toBeNull();
  });

  test('année du premier vol à défaut de mise en service, nom anglais s’il existe', () => {
    expect(cardData({ ...RAFALE, date_operationel: null, name_en: 'Rafale EN' }, 'en')).toMatchObject({ year: 1986, name: 'Rafale EN', country: 'United States' });
  });
});

describe('fabrication', () => {
  const plane = (id) => ({ ...RAFALE, id });

  test('une même image demandée deux fois n’est calculée qu’une fois, puis gardée', async () => {
    const render = jest.fn().mockResolvedValue(Buffer.from('x'));
    const images = createShareImages({ render });
    await Promise.all([images.get(RAFALE, 'fr'), images.get(RAFALE, 'fr')]);
    await images.get(RAFALE, 'fr');
    expect(render).toHaveBeenCalledTimes(1);
  });

  test('deux calculs à la fois au plus, file bornée, reprise après un échec', async () => {
    let running = 0;
    let peak = 0;
    const images = createShareImages({
      render: async () => {
        running += 1;
        peak = Math.max(peak, running);
        await new Promise((r) => setTimeout(r, 5));
        running -= 1;
        return Buffer.from('x');
      },
    });
    const results = await Promise.allSettled(Array.from({ length: 30 }, (_, i) => images.get(plane(i), 'fr')));
    expect(peak).toBe(2);
    expect(results.filter((r) => r.status === 'fulfilled')).toHaveLength(22);
    await expect(images.get(plane(29), 'fr')).resolves.toBeInstanceOf(Buffer);
  });

  test('un échec n’est pas gardé ; la plus ancienne image sort du cache plein', async () => {
    const render = jest.fn().mockRejectedValueOnce(new Error('photo illisible')).mockResolvedValue(Buffer.from('x'));
    const images = createShareImages({ render });
    await expect(images.get(RAFALE, 'fr')).rejects.toThrow('photo illisible');
    for (let i = 0; i <= 60; i++) await images.get(plane(i), 'fr');
    const before = render.mock.calls.length;
    await images.get(plane(60), 'fr');
    expect(render).toHaveBeenCalledTimes(before);
    await images.get(plane(0), 'fr');
    expect(render).toHaveBeenCalledTimes(before + 1);
  });
});

describe('GET /partage/<slug>-<id>.jpg', () => {
  const build = (rows, get) => {
    const app = express();
    const pool = { query: jest.fn().mockResolvedValue({ rows }) };
    app.use('/', createShareImageRouter(() => pool, { images: { get }, limiter: (req, res, next) => next() }));
    app.use((req, res) => res.status(404).end());
    return { app, pool };
  };
  const ok = jest.fn().mockResolvedValue(Buffer.from('jpeg'));

  test('adresse à jour : gardée un an ; ancienne empreinte : un jour', async () => {
    const { app } = build([RAFALE], ok);
    const fresh = await request(app).get(shareImagePath(RAFALE, 'fr'));
    expect(fresh.status).toBe(200);
    expect(fresh.headers['content-type']).toBe('image/jpeg');
    expect(fresh.headers['cache-control']).toBe('public, max-age=31536000, immutable');
    const old = await request(app).get('/partage/rafale-30.jpg?v=0000000000&lang=en');
    expect(old.headers['cache-control']).toBe('public, max-age=86400');
    expect(ok).toHaveBeenLastCalledWith(RAFALE, 'en');
  });

  test('image impossible : renvoi vers la photo, sans la garder', async () => {
    const { app } = build([RAFALE], jest.fn().mockRejectedValue(new Error('x')));
    const res = await request(app).get('/partage/rafale-30.jpg').redirects(0);
    expect(res.status).toBe(302);
    expect(res.headers.location).toBe(RAFALE.image_url);
    expect(res.headers['cache-control']).toBe('no-store');
  });

  test.each(['/partage/rafale.jpg', '/partage/rafale-30.png', '/partage/x-99999999999.jpg'])('%s : 404 sans requête en base', async (url) => {
    const { app, pool } = build([RAFALE], ok);
    expect((await request(app).get(url)).status).toBe(404);
    expect(pool.query).not.toHaveBeenCalled();
  });

  test('fiche inconnue ou sans photo : 404', async () => {
    expect((await request(build([], ok).app).get('/partage/x-1.jpg')).status).toBe(404);
    expect((await request(build([{ ...RAFALE, image_url: null }], ok).app).get('/partage/x-1.jpg')).status).toBe(404);
  });
});
