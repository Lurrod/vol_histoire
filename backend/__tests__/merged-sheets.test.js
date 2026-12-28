/**
 * Fiches nationales réunies à la fiche générale : table de correspondance,
 * accord avec la migration 011 et les fiches livrées, redirection HTTP.
 */
process.env.NODE_ENV = 'test';
process.env.JWT_SECRET = 'test-secret-key-for-jest';
process.env.REFRESH_SECRET = 'test-refresh-secret-key-for-jest';

const fs = require('fs');
const path = require('path');
const request = require('supertest');

jest.mock('../mailer', () => ({
  sendVerificationEmail: jest.fn(),
  sendPasswordResetEmail: jest.fn(),
  sendContactEmail: jest.fn(),
  sendEmailChangeConfirmation: jest.fn(),
  sendEmailChangeNotice: jest.fn(),
  sendAccountExistsNotice: jest.fn(),
  verifyConnection: jest.fn(),
}));

const app = require('../app');
const { slugify } = require('../utils/url');
const { MERGED_SHEETS, mergedSheetTarget } = require('../utils/merged-sheets');

const mockPool = { query: jest.fn() };

beforeAll(() => app.setPool(mockPool));
beforeEach(() => mockPool.query.mockReset());
afterAll(() => app.stopCleanup());

describe('mergedSheetTarget', () => {
  test.each(Object.entries(MERGED_SHEETS))('%s → %s', (oldName, target) => {
    expect(mergedSheetTarget(`${slugify(oldName)}-245`)).toBe(target);
  });

  test.each([
    ['fiche générale', 'mig-29-12'],
    ['ancien slug sans identifiant', 'mig-29-allemand'],
    ['texte vide', ''],
    ['valeur nulle', null],
  ])('%s : aucune cible', (_, slug) => {
    expect(mergedSheetTarget(slug)).toBeNull();
  });
});

describe('accord avec les données', () => {
  const DB_BACKUP = path.join(__dirname, '../db_backup');
  const sheetNames = new Set(fs.readdirSync(DB_BACKUP)
    .filter((f) => f.endsWith('.sql') && !/^(zz_|db\.|timeline_)/.test(f))
    .flatMap((f) => [...fs.readFileSync(path.join(DB_BACKUP, f), 'utf8').matchAll(/WHERE name = '((?:[^']|'')+)'/g)])
    .map((m) => m[1].replaceAll("''", "'")));

  test('chaque cible est une fiche livrée, aucune ancienne fiche ne l’est encore', () => {
    for (const [oldName, target] of Object.entries(MERGED_SHEETS)) {
      expect(sheetNames).toContain(target);
      expect(sheetNames).not.toContain(oldName);
    }
  });

  test('la migration 011 réunit exactement les mêmes fiches', () => {
    const sql = fs.readFileSync(path.join(__dirname, '../migrations/011_fiches_nationales.sql'), 'utf8');
    const values = sql.slice(sql.indexOf('INSERT INTO correspondances'), sql.indexOf('DO $$'));
    const pairs = [...values.matchAll(/\('([^']+)', '([^']+)'\)/g)].map((m) => [m[1], m[2]]);
    expect(Object.fromEntries(pairs)).toEqual(MERGED_SHEETS);
  });
});

describe('GET /details/<ancienne fiche nationale>', () => {
  test('301 vers la fiche générale, langue conservée', async () => {
    mockPool.query
      .mockResolvedValueOnce({ rows: [] }) // l'ancien identifiant n'existe plus
      .mockResolvedValueOnce({ rows: [{ id: 12, name: 'MiG-29' }] });
    const res = await request(app).get('/details/mig-29-allemand-245?lang=en').redirects(0);
    expect(res.status).toBe(301);
    expect(res.headers.location).toBe('/details/mig-29-12?lang=en');
    expect(mockPool.query.mock.calls[1][1]).toEqual(['MiG-29']);
  });

  test('404 si la fiche générale manque aussi, ou si l’avion n’a jamais existé', async () => {
    mockPool.query.mockResolvedValue({ rows: [] });
    expect((await request(app).get('/details/mig-29-allemand-245').redirects(0)).status).toBe(404);
    mockPool.query.mockClear();
    expect((await request(app).get('/details/avion-inconnu-99999').redirects(0)).status).toBe(404);
    expect(mockPool.query).toHaveBeenCalledTimes(1);
  });
});
