// e2e/tests/home-landing.spec.js
//
// Accueil v4.36.0 : hero, catalogue en un coup d'œil, comparateur, mur de
// photos, carte des nations, frise des conflits, appel final. Les données
// viennent de /api/home et /api/stats. La CI ne sème que cinq fiches (Rafale,
// F-22, Su-27, Mirage 2000, F-35) et deux conflits (Golfe, Libye) : aucune
// assertion ne dépend du catalogue de production.
const { test, expect } = require('../helpers/fixtures');

test.describe('Accueil — hero et chiffres', () => {
  test('le hero mène au catalogue et à la chronologie', async ({ page }) => {
    await page.goto('/');
    const hero = page.locator('.lp-hero');
    await expect(hero.locator('h1')).toHaveText('Encyclopédie de l’aviation militaire');
    await expect(hero.locator('a[href="/hangar"]')).toBeVisible();
    await expect(hero.locator('a[href="/timeline"]')).toBeVisible();
  });

  test('les chiffres du texte viennent de l\'API, pas du HTML', async ({ page }) => {
    await page.goto('/');
    const stats = await (await page.request.get('/api/stats')).json();
    const first = page.locator('.lp-hero [data-stat="airplanes"]');
    await expect(first).toHaveText(String(stats.airplanes), { timeout: 10000 });
    // Le compteur odomètre ne tourne qu'une fois sa tuile à l'écran ; le
    // nombre lisible est dans son .sr-only (les colonnes sont aria-hidden).
    const count = page.locator('#lp-count');
    await count.scrollIntoViewIfNeeded();
    await expect(count.locator('.sr-only')).toHaveText(String(stats.airplanes), { timeout: 10000 });
  });

  test('le bento range les fiches par génération et par constructeur', async ({ page }) => {
    await page.goto('/');
    const home = await (await page.request.get('/api/home')).json();
    expect(home.generations.length).toBeGreaterThan(0);
    await expect(page.locator('#lp-gens li')).toHaveCount(home.generations.length, { timeout: 10000 });
    await expect(page.locator('#lp-makers li').first()).toBeVisible({ timeout: 10000 });
  });
});

test.describe('Accueil — comparateur', () => {
  test('deux appareils choisis, barres et lien vers le hangar', async ({ page }) => {
    await page.goto('/');
    const selA = page.locator('#lp-vs-a');
    const selB = page.locator('#lp-vs-b');
    await expect.poll(() => selA.locator('option').count(), { timeout: 10000 }).toBeGreaterThan(1);

    const a = await selA.inputValue();
    const b = await selB.inputValue();
    expect(a).not.toBe(b);
    await expect(page.locator('#lp-vs-hangar')).toHaveAttribute('href', `/hangar?compare=${a},${b}`);
    await expect(page.locator('#lp-vs-link-a')).toHaveAttribute('href', /^\/details\//);
  });

  test('changer d\'appareil met à jour le lien de comparaison', async ({ page }) => {
    await page.goto('/');
    const selA = page.locator('#lp-vs-a');
    await expect.poll(() => selA.locator('option').count(), { timeout: 10000 }).toBeGreaterThan(2);
    const b = await page.locator('#lp-vs-b').inputValue();
    const values = await selA.locator('option').evaluateAll((opts) => opts.map((o) => o.value));
    const other = values.find((v) => v !== b && v !== values[0]) || values[0];
    // Le <select> est amélioré par VH.customSelect : on passe par le natif.
    await selA.selectOption(other, { force: true });
    await expect(page.locator('#lp-vs-hangar')).toHaveAttribute('href', `/hangar?compare=${other},${b}`);
  });
});

test.describe('Accueil — frise des conflits', () => {
  test('chaque barre ouvre la page de son conflit', async ({ page }) => {
    await page.goto('/');
    const bar = page.locator('#lp-frise .lp-frise__bar').first();
    await expect(bar).toHaveAttribute('href', /^\/conflits\/[a-z0-9-]+$/, { timeout: 10000 });
  });
});

test.describe('Accueil — langue et appel final', () => {
  test('l\'appel final mène au catalogue', async ({ page }) => {
    await page.goto('/');
    await expect(page.locator('.lp-close a[href="/hangar"]')).toBeVisible();
  });

  test('la page est traduite en anglais, sections dynamiques comprises', async ({ page }) => {
    await page.goto('/?lang=en');
    await expect(page.locator('#lp-hero-title')).toHaveText('Encyclopedia of military aviation');
    await expect(page.locator('#lp-compare-title')).toHaveText('Compare two aircraft');
    await expect(page.locator('#lp-vs-link-a')).not.toHaveText(/Fiche/, { timeout: 10000 });
  });
});
