// e2e/tests/weapons.spec.js
//
// Pages armement. Les attentes se lisent dans la page : la base locale porte le
// vrai catalogue, la CI cinq appareils.
const { test, expect } = require('../helpers/fixtures');

test.describe('Armement', () => {
  test('liste → arme → fiche → retour à l’arme depuis la liste des équipements', async ({ page }) => {
    await page.goto('/armement');
    const cards = page.locator('.mf-card');
    await expect(page.locator('#stat-a')).toHaveText(String(await cards.count()));
    const name = await cards.first().locator('.mf-card-name').innerText();
    await cards.first().click();
    await expect(page.locator('h1')).toHaveText(name);
    await expect(page.locator('.mf-prose p')).not.toHaveCount(0);

    const model = page.locator('.mf-model').first();
    const modelName = await model.locator('.mf-model-name').innerText();
    await model.click();
    await expect(page.locator('#aircraft-name')).toHaveText(modelName);
    await page.locator('#armament-list a', { hasText: name }).first().click();
    await expect(page.locator('h1')).toHaveText(name);
  });

  test('raccourci : mène à la famille d’armes choisie', async ({ page }) => {
    await page.goto('/armement');
    const link = page.locator('.mf-families a').last();
    const target = (await link.getAttribute('href')).split('#')[1];
    await link.click();
    await expect(page.locator(`#${target} h2`)).toBeInViewport();
  });

  test('page étroite : seule la frise défile à l’horizontale', async ({ page }) => {
    await page.setViewportSize({ width: 390, height: 844 });
    const overflow = () => page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth);
    await page.goto('/armement');
    expect(await overflow()).toBeLessThanOrEqual(0);
    await page.locator('.mf-card').first().click();
    await expect(page.locator('.mf-strip')).toBeVisible();
    expect(await overflow()).toBeLessThanOrEqual(0);
  });

  test('photo : affichée dans la liste et sur la page, avec son auteur et sa licence', async ({ page }) => {
    const loaded = (img) => expect.poll(() => img.evaluate((el) => el.complete && el.naturalWidth)).toBeGreaterThan(0);
    // Langue demandée d'emblée : sinon la page est reprise dans celle du navigateur en cours de test.
    await page.goto('/armement?lang=en');
    const card = page.locator('.mf-card', { has: page.locator('.mf-card-photo img') }).first();
    await card.scrollIntoViewIfNeeded();
    await loaded(card.locator('img'));
    await card.click();
    await loaded(page.locator('.mf-photo img'));
    await expect(page.locator('.mf-photo figcaption a', { hasText: 'Wikimedia Commons' })).toBeVisible();
  });

  test('arme inconnue : 404', async ({ request }) => {
    expect((await request.get('/armement/inconnue')).status()).toBe(404);
  });
});
