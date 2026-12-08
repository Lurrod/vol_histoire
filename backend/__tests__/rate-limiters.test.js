/**
 * Limiteur de la vérification du mot de passe actuel (SEC-005) : seuls les
 * échecs comptent, par compte connecté.
 */
const express = require('express');
const request = require('supertest');
const { createRateLimiters, LIMITER_DEFS } = require('../middleware/rate-limiters');

describe('limiteur currentPassword', () => {
  const env = process.env.NODE_ENV;
  // En NODE_ENV=test, les limiteurs sont désactivés (skip) : on les active ici.
  beforeAll(() => { process.env.NODE_ENV = 'development'; });
  afterAll(() => { process.env.NODE_ENV = env; });

  function appFor() {
    const { limiters } = createRateLimiters();
    const app = express();
    app.use((req, res, next) => { req.user = { id: Number(req.get('x-user')) }; next(); });
    app.post('/check', limiters.currentPassword, (req, res) => res.status(req.get('x-ok') ? 200 : 403).end());
    return app;
  }

  test('déclaré : 10 échecs par compte', () => {
    const def = LIMITER_DEFS.find((d) => d.key === 'currentPassword');
    expect(def).toMatchObject({ max: 10, perUser: true, failuresOnly: true });
  });

  test('les réussites ne comptent pas ; le 11e échec est refusé en 429', async () => {
    const app = appFor();
    for (let i = 0; i < 20; i++) {
      expect((await request(app).post('/check').set('x-user', '1').set('x-ok', '1')).status).toBe(200);
    }
    for (let i = 0; i < 10; i++) {
      expect((await request(app).post('/check').set('x-user', '1')).status).toBe(403);
    }
    expect((await request(app).post('/check').set('x-user', '1')).status).toBe(429);
  });

  test('une erreur de validation (400) ne compte pas comme un échec de mot de passe', async () => {
    const { limiters } = createRateLimiters();
    const app = express();
    app.use((req, res, next) => { req.user = { id: 7 }; next(); });
    app.post('/check', limiters.currentPassword, (req, res) => res.status(400).end());
    for (let i = 0; i < 15; i++) {
      expect((await request(app).post('/check')).status).toBe(400);
    }
  });

  test('clé par compte : un autre compte derrière la même IP n’est pas bloqué', async () => {
    const app = appFor();
    for (let i = 0; i < 10; i++) await request(app).post('/check').set('x-user', '1');
    expect((await request(app).post('/check').set('x-user', '1')).status).toBe(429);
    expect((await request(app).post('/check').set('x-user', '2')).status).toBe(403);
  });
});

/**
 * Limiteur des demandes de changement d'adresse (audit run-2) : chaque demande
 * envoie un mail à une adresse choisie par le compte. Seules les demandes du
 * titulaire portant un email comptent, par compte connecté, réussies ou non.
 */
describe('limiteur emailChange', () => {
  const env = process.env.NODE_ENV;
  beforeAll(() => { process.env.NODE_ENV = 'development'; });
  afterAll(() => { process.env.NODE_ENV = env; });

  function appFor() {
    const { limiters } = createRateLimiters();
    const app = express();
    app.use(express.json());
    app.use((req, res, next) => { req.user = { id: Number(req.get('x-user')) }; next(); });
    app.put('/users/:id', limiters.emailChange, (req, res) => res.status(200).end());
    return app;
  }
  const put = (app, { user = '1', id = '1', body }) =>
    request(app).put(`/users/${id}`).set('x-user', user).send(body);

  test('déclaré : 3 demandes par compte, réussies comprises', () => {
    const def = LIMITER_DEFS.find((d) => d.key === 'emailChange');
    expect(def).toMatchObject({ max: 3, perUser: true });
    expect(def.failuresOnly).toBeFalsy();
  });

  test('la 4e demande de changement d\'adresse est refusée en 429', async () => {
    const app = appFor();
    for (let i = 0; i < 3; i++) {
      expect((await put(app, { body: { email: `cible${i}@example.test`, currentPassword: 'x' } })).status).toBe(200);
    }
    expect((await put(app, { body: { email: 'cible9@example.test', currentPassword: 'x' } })).status).toBe(429);
  });

  test('ne compte pas les modifications sans email, ni l\'admin sur le compte d\'un autre', async () => {
    const app = appFor();
    for (let i = 0; i < 10; i++) {
      expect((await put(app, { body: { name: `Nom ${i}` } })).status).toBe(200);
      expect((await put(app, { user: '1', id: '2', body: { email: `autre${i}@example.test` } })).status).toBe(200);
    }
    expect((await put(app, { body: { email: 'moi@example.test', currentPassword: 'x' } })).status).toBe(200);
  });

  test('clé par compte : un autre compte derrière la même IP n\'est pas bloqué', async () => {
    const app = appFor();
    for (let i = 0; i < 3; i++) await put(app, { body: { email: `a${i}@example.test` } });
    expect((await put(app, { body: { email: 'a9@example.test' } })).status).toBe(429);
    expect((await put(app, { user: '2', id: '2', body: { email: 'b@example.test' } })).status).toBe(200);
  });
});
