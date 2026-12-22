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

/**
 * Plafonds par destinataire (SEC-001) : une adresse reçoit au plus un message
 * par minute et cinq par jour, quelle que soit l'IP du demandeur.
 */
describe('limiteurs par destinataire', () => {
  const env = process.env.NODE_ENV;
  beforeAll(() => { process.env.NODE_ENV = 'development'; });
  afterAll(() => { process.env.NODE_ENV = env; });
  afterEach(() => jest.restoreAllMocks());

  function appFor(usage) {
    const { limiters } = createRateLimiters();
    const app = express();
    app.set('trust proxy', true);
    app.use(express.json());
    app.use((req, res, next) => { req.user = { id: 1 }; next(); });
    const pair = [limiters[`${usage}Minute`], limiters[`${usage}Day`]];
    app.post('/mail', pair, (req, res) => res.status(req.get('x-refuse') ? 400 : 200).end());
    app.put('/users/:id', pair, (req, res) => res.status(200).end());
    return app;
  }
  let ip = 0;
  const post = (app, email, headers = {}) =>
    request(app).post('/mail').set('X-Forwarded-For', `10.0.0.${ip += 1}`).set(headers).send(email === undefined ? {} : { email });

  test.each(['activationMail', 'resetMail'])('%s : second envoi refusé en 429 depuis une autre IP, casse et espaces ignorés', async (usage) => {
    const app = appFor(usage);
    expect((await post(app, 'pilote@example.test')).status).toBe(200);
    const again = await post(app, ' Pilote@Example.test ');
    expect(again.status).toBe(429);
    expect(again.body.message).toMatch(/Patientez une minute/);
    expect((await post(app, 'autre@example.test')).status).toBe(200);
  });

  test('cinq envois par jour, espacés d\'une minute ; le sixième est refusé', async () => {
    const app = appFor('resetMail');
    let now = Date.now();
    jest.spyOn(Date, 'now').mockImplementation(() => now);
    for (let i = 0; i < 5; i++) {
      expect((await post(app, 'pilote@example.test')).status).toBe(200);
      now += 61 * 1000;
    }
    const sixth = await post(app, 'pilote@example.test');
    expect(sixth.status).toBe(429);
    expect(sixth.body.message).toMatch(/aujourd'hui/);
    now += 24 * 60 * 60 * 1000;
    expect((await post(app, 'pilote@example.test')).status).toBe(200);
  });

  test('une demande refusée (400) ne compte pas ; sans adresse, rien n\'est compté', async () => {
    const app = appFor('activationMail');
    for (let i = 0; i < 3; i++) {
      expect((await post(app, 'pilote@example.test', { 'x-refuse': '1' })).status).toBe(400);
      expect((await post(app, undefined)).status).toBe(200);
    }
    expect((await post(app, 'pilote@example.test')).status).toBe(200);
  });

  test('changement d\'adresse : seule la demande du titulaire compte', async () => {
    const app = appFor('emailChangeMail');
    const put = (id, body) => request(app).put(`/users/${id}`).send(body);
    expect((await put(2, { email: 'cible@example.test' })).status).toBe(200);
    expect((await put(2, { email: 'cible@example.test' })).status).toBe(200);
    expect((await put(1, { name: 'Nom' })).status).toBe(200);
    expect((await put(1, { email: 'cible@example.test' })).status).toBe(200);
    expect((await put(1, { email: 'cible@example.test' })).status).toBe(429);
  });

  test('changement d\'adresse : l\'adresse actuelle renvoyée telle quelle ne compte pas', async () => {
    const { limiters } = createRateLimiters();
    const app = express();
    app.use(express.json());
    app.use((req, res, next) => { req.user = { id: 1, email: 'zoe@test.local' }; next(); });
    app.put('/users/:id', limiters.emailChangeMailMinute, (req, res) => res.status(200).end());
    const put = (email) => request(app).put('/users/1').send({ name: 'Zoé', email });
    for (let i = 0; i < 3; i++) expect((await put(' Zoe@test.local')).status).toBe(200);
    expect((await put('neuve@test.local')).status).toBe(200);
    expect((await put('neuve@test.local')).status).toBe(429);
  });

  test('connexion coupée avant la réponse : l\'envoi reste compté', async () => {
    const { limiters } = createRateLimiters();
    const app = express();
    app.use(express.json());
    let release;
    const closed = new Promise((resolve) => { release = resolve; });
    app.post('/mail', limiters.activationMailMinute, (req, res) => {
      if (req.get('x-abort')) { res.once('close', release); req.socket.destroy(); return; }
      res.status(200).end();
    });
    await expect(request(app).post('/mail').set('x-abort', '1').send({ email: 'a@test.local' })).rejects.toThrow();
    await closed;
    await new Promise((resolve) => { setTimeout(resolve, 20); });
    expect((await request(app).post('/mail').send({ email: 'a@test.local' })).status).toBe(429);
  });

  test('nom+1@ et nom+2@ : une seule boîte, un seul quota', async () => {
    const { limiters } = createRateLimiters();
    const app = express();
    app.use(express.json());
    app.post('/mail', limiters.activationMailMinute, (req, res) => res.status(200).end());
    const send = (email) => request(app).post('/mail').send({ email });
    expect((await send('zoe+1@test.local')).status).toBe(200);
    expect((await send('zoe+2@test.local')).status).toBe(429);
    expect((await send('zoe@test.local')).status).toBe(429);
    expect((await send('lea@test.local')).status).toBe(200);
  });

  test('la clé ne contient pas l\'adresse (Redis)', () => {
    const defs = LIMITER_DEFS.filter((d) => d.perRecipient);
    expect(defs.map((d) => d.key)).toEqual([
      'activationMailMinute', 'activationMailDay', 'resetMailMinute', 'resetMailDay',
      'emailChangeMailMinute', 'emailChangeMailDay',
    ]);
  });
});
