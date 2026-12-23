// e2e/tests/manufacturers.spec.js
//
// Pages constructeurs, et ce que la fiche appareil dessine en plus : glossaire,
// fiche suivante, image de partage. Les attentes se lisent dans la page ou
// l'API : la base locale porte le vrai catalogue, la CI cinq appareils.
const { test, expect } = require('../helpers/fixtures');
const { URL } = require('url');

test.describe('Constructeurs', () => {
  test('liste → constructeur → fiche → retour au constructeur', async ({ page }) => {
    await page.goto('/constructeurs');
    const cards = page.locator('.mf-card');
    await expect(page.locator('#stat-a')).toHaveText(String(await cards.count()));
    const name = await cards.first().locator('.mf-card-name').innerText();
    await cards.first().click();
    await expect(page.locator('h1')).toContainText(name);
    await expect(page.locator('.mf-prose p')).not.toHaveCount(0);

    const model = page.locator('.mf-model').first();
    const modelName = await model.locator('.mf-model-name').innerText();
    await model.click();
    await expect(page.locator('#aircraft-name')).toHaveText(modelName);
    const back = page.locator('#hero-manufacturer a');
    await expect(back).toHaveText(name);
    await back.click();
    await expect(page.locator('h1')).toContainText(name);
  });

  test('langue mémorisée différente de la page servie : contenu repris en anglais', async ({ page }) => {
    await page.addInitScript(() => window.localStorage.setItem('vol-histoire-lang', 'en'));
    await page.goto('/constructeurs');
    await expect(page.locator('#catalogue-content')).toHaveAttribute('data-lang', 'en');
    await expect(page.locator('h1')).toContainText('Manufacturers');
    await expect(page.locator('html')).toHaveAttribute('lang', 'en');
  });

  test('page étroite : seule la frise défile à l’horizontale', async ({ page }) => {
    await page.setViewportSize({ width: 390, height: 844 });
    await page.goto('/constructeurs');
    await page.locator('.mf-card').first().click();
    await expect(page.locator('.mf-strip')).toBeVisible();
    expect(await page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth)).toBeLessThanOrEqual(0);
  });

  test('constructeur inconnu : 404', async ({ request }) => {
    expect((await request.get('/constructeurs/inconnu')).status()).toBe(404);
  });
});

test('l’image de partage annoncée par la fiche existe', async ({ page, request }) => {
  const { data } = await (await request.get('/api/airplanes?limit=1')).json();
  await page.goto(`/details/x-${data[0].id}`);
  const content = await page.locator('meta[property="og:image"]').getAttribute('content');
  const url = new URL(content);
  test.skip(!url.pathname.startsWith('/partage/'), 'fiche sans photo locale');
  const res = await request.get(url.pathname + url.search);
  expect(res.status()).toBe(200);
  expect(res.headers()['content-type']).toBe('image/jpeg');
  expect(res.headers()['cache-control']).toContain('immutable');
});

test('glossaire : la définition s’ouvre au clavier et se ferme avec Échap', async ({ page, request }) => {
  const { data } = await (await request.get('/api/airplanes?limit=1')).json();
  // Récit imposé : les fiches du jeu de CI ne citent pas de terme connu.
  await page.route((url) => url.pathname === `/api/airplanes/${data[0].id}`, async (route) => {
    const response = await route.fetch();
    await route.fulfill({ response, json: { ...(await response.json()), description: 'Une aile delta.' } });
  });
  await page.goto(`/details/x-${data[0].id}`);
  const term = page.locator('.gloss');
  await expect(term).toHaveText('aile delta');
  // Un défilement ferme la définition, et la page peut encore bouger pendant son chargement
  // (focus, photo qui arrive) : on rouvre jusqu'à ce qu'elle soit posée.
  await expect(async () => {
    await term.focus();
    if (await term.getAttribute('aria-expanded') !== 'true') await page.keyboard.press('Enter');
    await expect(term).toHaveAttribute('aria-expanded', 'true', { timeout: 500 });
    await expect(page.locator('.gloss-pop')).toBeVisible({ timeout: 500 });
  }).toPass();
  await page.keyboard.press('Escape');
  await expect(page.locator('.gloss-pop')).toBeHidden();
});
