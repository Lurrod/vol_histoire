// e2e/tests/timeline-interaction.spec.js
// Parcours critique : frise horizontale « Le Journal de Bord »
// - Tête : 3 compteurs (événements, appareils, conflits) et filtres
// - Piste : un chapitre par décennie (panneau de récit + colonnes d'année avec
//   événements et appareils marquants), bandes de conflits
// - Navigation : mini-carte, clavier, molette (défilement horizontal), lien direct
// - Tiroir d'une année : ouverture, contenu, précédent / suivant, Échap
// - Rendu serveur : le texte des chapitres existe sans JavaScript
// - Sous 48 em : frise verticale

const { test, expect } = require('../helpers/fixtures');

const DECADES = [1940, 1950, 1960, 1970, 1980, 1990, 2000, 2010, 2020];

/* Année affichée par la mini-carte (odomètre : valeur lisible dans .sr-only). */
const barYear = page => page.locator('#tl-bar-year .sr-only');
const readYear = async page => Number(await barYear(page).textContent());

test.describe('Timeline — piste horizontale', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/timeline');
    // Le serveur rend déjà les chapitres : attendre la mini-carte, posée par
    // le script en même temps que les filtres et le tiroir.
    await page.waitForSelector('.tl-map-decade', { timeout: 15000 });
  });

  /* ------------------------------- TÊTE --------------------------------- */

  test('les 3 compteurs s\'animent (événements + appareils > 0, conflits ≥ 0)', async ({ page }) => {
    // Compteurs « odomètre » : la valeur lisible est dans .sr-only, posée dès
    // le départ de l'animation (les colonnes de chiffres sont aria-hidden).
    const value = async id => {
      const sr = page.locator(`#${id} .sr-only`);
      await expect(sr).toHaveText(/^\d+$/, { timeout: 8000 });
      return Number(await sr.textContent());
    };
    expect(await value('tl-stat-events')).toBeGreaterThan(0);
    expect(await value('tl-stat-aircraft')).toBeGreaterThan(0);
    expect(await value('tl-stat-wars')).toBeGreaterThanOrEqual(0);
    await expect(page.locator('h1.tl-title')).toBeVisible();
  });

  /* ------------------------------ CHAPITRES ----------------------------- */

  test('une section par décennie, chacune avec son panneau de récit', async ({ page }) => {
    const chapters = page.locator('#tl-chapters .tl-chapter');
    await expect(chapters).toHaveCount(DECADES.length);
    const decades = await chapters.evaluateAll(els => els.map(el => Number(el.dataset.decade)));
    expect(decades).toEqual(DECADES);
    // Chaque colonne d'année porte son identifiant d'ancre.
    await expect(page.locator('#ch-1960 .tl-year#y-1962')).toBeAttached();
    await expect(page.locator('.tl-year#y-1945')).toBeAttached();
  });

  test('le panneau d\'un chapitre : décennie, libellé, titre, récit, compteurs', async ({ page }) => {
    const panel = page.locator('#ch-1940 .tl-panel');
    await expect(panel).toBeVisible();
    // La frise commence en 1945 : le chapitre « 1940 » affiche sa première année réelle.
    await expect(panel.locator('.tl-panel-decade')).toHaveText('1945');
    await expect(panel.locator('.tl-panel-meta')).toContainText('1945–1949');
    await expect(panel.locator('.tl-panel-meta')).toContainText(/Chapitre · 01/);
    await expect(panel.locator('.tl-panel-label')).not.toBeEmpty();
    const title = panel.locator('h2.tl-panel-title');
    await expect(title).toHaveAttribute('id', 'ch-1940-title');
    await expect(title).not.toBeEmpty();
    const text = (await panel.locator('.tl-panel-text').textContent()).trim();
    expect(text.length).toBeGreaterThan(80); // paragraphe éditorial non vide
    await expect(panel.locator('.tl-panel-counts')).toContainText(/événement/);
    await expect(panel.locator('.tl-panel-counts')).toContainText(/appareil/);
  });

  /* ----------------------------- ÉVÉNEMENTS ----------------------------- */

  test('un événement éditorial : type, date, titre et texte', async ({ page }) => {
    const ev = page.locator('#y-1945 .tl-event').first();
    await expect(ev).toBeAttached();
    expect((await ev.locator('.tl-event-kind').textContent()).trim().length).toBeGreaterThan(0);
    await expect(ev.locator('time')).toHaveAttribute('datetime', /^1945-\d{2}-\d{2}$/);
    await expect(ev.locator('.tl-event-title')).not.toBeEmpty();
    await expect(ev.locator('.tl-event-text')).toBeAttached();
  });

  test('les appareils marquants d\'une année pointent vers /details/<slug>-<id>', async ({ page }) => {
    const planes = page.locator('.tl-year-planes a.tl-plane');
    expect(await planes.count()).toBeGreaterThanOrEqual(1);
    const href = await planes.first().getAttribute('href');
    expect(href).toMatch(/^\/details\/[a-z0-9-]+-\d+$/);
    await expect(planes.first().locator('.tl-plane-name')).not.toBeEmpty();
  });

  test('clic sur un appareil marquant → navigation vers sa fiche', async ({ page }) => {
    const plane = page.locator('.tl-year-planes a.tl-plane').first();
    await plane.scrollIntoViewIfNeeded();
    await plane.click();
    await page.waitForURL(/\/details\/[a-z0-9-]+-\d+$/);
  });

  test('un événement lié à un appareil expose une carte vers /details/ (si présent)', async ({ page }) => {
    const links = page.locator('.tl-event-plane');
    if (await links.count() === 0) test.skip(true, 'Aucun événement lié à un appareil dans le jeu de données');
    expect(await links.first().getAttribute('href')).toMatch(/^\/details\/[a-z0-9-]+-\d+$/);
  });

  /* ------------------------------ CONFLITS ------------------------------ */

  test('les bandes de conflits pointent vers /conflits/<slug>', async ({ page }) => {
    const links = page.locator('#tl-wars a.tl-war-link');
    await expect(links.first()).toBeAttached();
    const href = await links.first().getAttribute('href');
    expect(href).toMatch(/^\/conflits\/[a-z0-9-]+$/);
  });

  /* ---------------------------- MINI-CARTE ------------------------------ */

  test('la mini-carte affiche l\'année courante, une époque et un bouton par décennie', async ({ page }) => {
    await expect(barYear(page)).toHaveText(/^(19[4-9]\d|20[0-2]\d)$/);
    await expect(page.locator('#tl-bar-era')).not.toBeEmpty();
    await expect(page.locator('#tl-map .tl-map-decade')).toHaveCount(DECADES.length);
    await expect(page.locator('#tl-map .tl-map-decade[aria-current="true"]')).toHaveCount(1);
  });

  test('clic sur une décennie de la mini-carte → décennie active et piste déplacée', async ({ page }) => {
    const target = page.locator('#tl-map .tl-map-decade[data-decade="2010"]');
    const scroller = page.locator('#tl-scroller');
    const before = await scroller.evaluate(el => el.scrollLeft);
    await target.click();
    await expect(target).toHaveAttribute('aria-current', 'true', { timeout: 8000 });
    await expect(page.locator('#tl-map .tl-map-decade[aria-current="true"]')).toHaveCount(1);
    expect(await scroller.evaluate(el => el.scrollLeft)).toBeGreaterThan(before);
    // Le chapitre ciblé est à l'écran.
    await expect.poll(() => page.locator('#ch-2010').evaluate(el => {
      const r = el.getBoundingClientRect();
      return r.left < window.innerWidth && r.right > 0;
    })).toBe(true);
  });

  /* ------------------------------- CLAVIER ------------------------------ */

  test('clavier : → change l\'année affichée, ← revient', async ({ page }) => {
    const start = await readYear(page);
    await page.keyboard.press('ArrowRight');
    await expect.poll(() => readYear(page), { timeout: 8000 }).toBeGreaterThan(start);
    const moved = await readYear(page);
    await page.keyboard.press('ArrowLeft');
    await expect.poll(() => readYear(page), { timeout: 8000 }).toBeLessThan(moved);
  });

  test('clavier : ↓ passe à la décennie suivante, ↑ revient, Fin et Début aux deux bouts', async ({ page }) => {
    const active = () => page.locator('#tl-map .tl-map-decade[aria-current="true"]').getAttribute('data-decade');
    await expect.poll(active).toBe('1940');
    await page.keyboard.press('ArrowDown');
    await expect.poll(active, { timeout: 8000 }).toBe('1950');
    await page.keyboard.press('ArrowUp');
    await expect.poll(active, { timeout: 8000 }).toBe('1940');
    await page.keyboard.press('End');
    await expect.poll(active, { timeout: 8000 }).toBe('2020');
    await page.keyboard.press('Home');
    await expect.poll(active, { timeout: 8000 }).toBe('1940');
  });

  /* -------------------------------- MOLETTE ----------------------------- */

  test('la molette verticale fait défiler la piste à l\'horizontale', async ({ page }) => {
    const scroller = page.locator('#tl-scroller');
    const box = await scroller.boundingBox();
    await page.mouse.move(box.x + box.width / 2, box.y + box.height / 2);
    expect(await scroller.evaluate(el => el.scrollLeft)).toBe(0);
    const scrollY = await page.evaluate(() => window.scrollY);
    await page.mouse.wheel(0, 800);
    await expect.poll(() => scroller.evaluate(el => el.scrollLeft), { timeout: 8000 }).toBeGreaterThan(100);
    expect(await page.evaluate(() => window.scrollY)).toBe(scrollY);
  });

  /* ----------------------------- LIEN DIRECT ---------------------------- */

  test('lien direct /timeline#1962 : la piste se place sur l\'année', async ({ page }) => {
    // Le hash n'est lu qu'au chargement : repartir d'une page vierge.
    await page.goto('about:blank');
    await page.goto('/timeline#1962');
    await page.waitForSelector('.tl-map-decade', { timeout: 15000 });
    await expect.poll(() => readYear(page), { timeout: 8000 }).toBe(1962);
    await expect(page.locator('#tl-map .tl-map-decade[aria-current="true"]')).toHaveAttribute('data-decade', '1960');
  });

  test('lien direct /timeline#ch-1990 : la piste se place sur la décennie', async ({ page }) => {
    // Le hash n'est lu qu'au chargement : repartir d'une page vierge.
    await page.goto('about:blank');
    await page.goto('/timeline#ch-1990');
    await page.waitForSelector('.tl-map-decade', { timeout: 15000 });
    await expect(page.locator('#tl-map .tl-map-decade[aria-current="true"]')).toHaveAttribute('data-decade', '1990', { timeout: 8000 });
  });

  /* ------------------------------- TIROIR ------------------------------- */

  test('clic sur un repère d\'année → tiroir de l\'année avec ses appareils', async ({ page }) => {
    const sheet = page.locator('#tl-sheet');
    await expect(sheet).not.toHaveAttribute('open', /.*/);
    const tick = page.locator('#y-1984 .tl-tick');
    await tick.scrollIntoViewIfNeeded();
    await tick.click();
    await expect(sheet).toHaveAttribute('open', '');
    await expect(page.locator('#tl-sheet-title')).toHaveText('1984');
    const chips = sheet.locator('.tl-sheet-body ul.tl-chips a');
    expect(await chips.count()).toBeGreaterThanOrEqual(1);
    expect(await chips.first().getAttribute('href')).toMatch(/^\/details\/[a-z0-9-]+-\d+$/);
    await expect(sheet.locator('.tl-sheet-body a[href^="/hangar"]').first()).toBeAttached();
  });

  test('clic sur le titre d\'un événement → tiroir de son année, avec l\'événement', async ({ page }) => {
    const open = page.locator('#y-1945 .tl-event-open').first();
    await open.scrollIntoViewIfNeeded();
    const title = (await open.textContent()).trim();
    await open.click();
    await expect(page.locator('#tl-sheet')).toHaveAttribute('open', '');
    await expect(page.locator('#tl-sheet-title')).toHaveText('1945');
    await expect(page.locator('#tl-sheet .tl-sheet-body')).toContainText(title);
  });

  test('clic sur le texte tronqué d\'un événement → tiroir de son année', async ({ page }) => {
    const text = page.locator('#y-1945 .tl-event-text').first();
    await text.scrollIntoViewIfNeeded();
    // Clic réel au centre du texte : le masque de fondu (mask-image) ne doit
    // pas passer au-dessus de la zone cliquable de la carte.
    await text.click({ force: true });
    await expect(page.locator('#tl-sheet')).toHaveAttribute('open', '');
    await expect(page.locator('#tl-sheet-title')).toHaveText('1945');
  });

  test('tiroir : précédent / suivant changent d\'année, Échap ferme', async ({ page }) => {
    const sheet = page.locator('#tl-sheet');
    const title = page.locator('#tl-sheet-title');
    const tick = page.locator('#y-1945 .tl-tick');
    await tick.scrollIntoViewIfNeeded();
    await tick.click();
    await expect(sheet).toHaveAttribute('open', '');
    await expect(sheet.locator('[data-sheet="prev"]')).toBeDisabled(); // première année du jeu
    const next = sheet.locator('[data-sheet="next"]');
    await expect(next).toBeEnabled();
    const nextYear = (await next.locator('.tl-sheet-nav-year').textContent()).trim();
    expect(Number(nextYear)).toBeGreaterThan(1945);
    await next.click();
    await expect(title).toHaveText(nextYear);
    await sheet.locator('[data-sheet="prev"]').click();
    await expect(title).toHaveText('1945');

    await page.keyboard.press('Escape');
    await expect(sheet).not.toHaveAttribute('open', /.*/, { timeout: 5000 });
  });

  test('tiroir : le bouton de fermeture le referme', async ({ page }) => {
    const tick = page.locator('#y-1945 .tl-tick');
    await tick.click();
    await expect(page.locator('#tl-sheet')).toHaveAttribute('open', '');
    await page.locator('#tl-sheet .tl-sheet-close').click();
    await expect(page.locator('#tl-sheet')).not.toHaveAttribute('open', /.*/, { timeout: 5000 });
  });

  /* ------------------------------ FILTRES ------------------------------- */

  test('filtre par nation : URL partageable, frise filtrée, retour à tout afficher', async ({ page }) => {
    const nations = await page.locator('#tl-lens-nation option').evaluateAll(opts => opts.map(o => o.value).filter(Boolean));
    if (nations.length < 2) test.skip(true, 'Une seule nation dans le jeu de données');
    const items = page.locator('.tl-year-planes a.tl-plane');
    const total = await items.count();
    expect(total).toBeGreaterThanOrEqual(2);

    // Le <select> natif reste la source de vérité (masqué sous la liste personnalisée).
    await page.evaluate(v => {
      const sel = document.getElementById('tl-lens-nation');
      sel.value = v;
      sel.dispatchEvent(new Event('change', { bubbles: true }));
    }, nations[0]);
    await expect(page).toHaveURL(new RegExp('nation=' + encodeURIComponent(nations[0]).replace(/%20/g, '(\\+|%20)')));
    // La frise se redessine dans une transition (morphing) : une image plus
    // tard que l'URL. On attend le nouveau compte au lieu de le lire d'un coup.
    await expect.poll(() => items.count()).toBeLessThan(total);
    await expect(page.locator('#tl-lens-reset')).toBeVisible();

    await page.locator('#tl-lens-reset').click();
    await expect(page).not.toHaveURL(/nation=/);
    await expect(items).toHaveCount(total);
  });

  /* ------------------------------- HANGAR ------------------------------- */

  test('lien « Voir ces appareils dans le hangar » → hangar filtré sur la décennie', async ({ page }) => {
    const link = page.locator('.tl-hangar-link').first();
    const href = await link.getAttribute('href');
    expect(href).toMatch(/^\/hangar\?decade=(19[4-9]0|20[0-2]0)$/);
    await link.scrollIntoViewIfNeeded();
    await link.click();
    await page.waitForURL(/\/hangar\?decade=/);
    await expect(page.locator('.active-filter')).toContainText(/Années|s$/);
  });

  /* -------------------------------- API --------------------------------- */

  test('GET /api/timeline répond 200 + structure { decades, wars }', async ({ request }) => {
    const res = await request.get('/api/timeline');
    expect(res.status()).toBe(200);
    const body = await res.json();
    expect(Array.isArray(body.decades)).toBe(true);
    expect(Array.isArray(body.wars)).toBe(true);
    expect(body.decades.length).toBe(DECADES.length);
    expect(body.decades.filter(d => (d.events?.length || 0) > 0).length).toBeGreaterThan(0);
  });
});

test.describe('Timeline — rendu serveur', () => {
  test('sans JavaScript, la page contient le texte des chapitres', async ({ browser }) => {
    const ctx = await browser.newContext({ javaScriptEnabled: false });
    const page = await ctx.newPage();
    await page.goto('/timeline');
    const chapters = page.locator('.tl-chapter--ssr');
    expect(await chapters.count()).toBeGreaterThanOrEqual(1);
    await expect(chapters.first().locator('.tl-panel-text')).not.toBeEmpty();
    await expect(chapters.first().locator('h2.tl-panel-title')).not.toBeEmpty();
    expect(await page.locator('.tl-chapter--ssr .tl-year[data-year]').count()).toBeGreaterThanOrEqual(10);
    expect(await page.locator('.tl-chapter--ssr a.tl-plane[href^="/details/"]').count()).toBeGreaterThanOrEqual(1);
    await ctx.close();
  });
});

test.describe('Timeline — chargement', () => {
  // Largeurs des portables courants : la page y sautait de moitié (CLS 0,50).
  for (const size of [{ width: 1366, height: 768 }, { width: 1280, height: 720 }]) {
    test(`la page ne saute pas au chargement (${size.width} px)`, async ({ page, browserName }) => {
      test.skip(browserName !== 'chromium', 'décalages mesurables dans Chromium seulement');
      await page.setViewportSize(size);
      await page.addInitScript(() => {
        window.__cls = 0;
        new window.PerformanceObserver((list) => {
          for (const entry of list.getEntries()) if (!entry.hadRecentInput) window.__cls += entry.value;
        }).observe({ type: 'layout-shift', buffered: true });
      });
      await page.goto('/timeline', { waitUntil: 'networkidle' });
      await page.waitForSelector('.tl-map-decade');
      await page.evaluate(() => document.fonts.ready);
      expect(await page.evaluate(() => window.__cls)).toBeLessThan(0.05);
    });
  }

  // La fixture mémorise le français : le serveur doit l'écrire aussi, sinon le
  // navigateur reconstruit la piste dans la bonne langue (cas des mesures
  // ci-dessus, où le navigateur demande l'anglais).
  test.describe('langue du navigateur identique', () => {
    test.use({ locale: 'fr-FR' });

    test('la piste du serveur est gardée, sans balisage affiché en texte', async ({ page }) => {
      await page.goto('/timeline');
      await page.waitForSelector('.tl-map-decade');
      await expect(page.locator('.tl-chapter--ssr')).toHaveCount(DECADES.length);
      expect(await page.locator('#tl-chapters').innerText()).not.toMatch(/<(ul|li|cite|a)\b/);
    });
  });
});

test.describe('Timeline — frise verticale (mobile)', () => {
  test.use({ viewport: { width: 390, height: 844 } });

  test('sous 48 em la page défile et les chapitres s\'empilent', async ({ page }) => {
    await page.goto('/timeline');
    await page.waitForSelector('.tl-map-decade', { timeout: 15000 });
    const chapters = page.locator('#tl-chapters .tl-chapter');
    await expect(chapters).toHaveCount(DECADES.length);

    // Pas de défilement horizontal de la piste ; les chapitres sont l'un sous l'autre.
    const overflowX = await page.locator('#tl-scroller').evaluate(el => el.scrollWidth - el.clientWidth);
    expect(overflowX).toBeLessThanOrEqual(1);
    const tops = await chapters.evaluateAll(els => els.map(el => el.getBoundingClientRect().top + window.scrollY));
    expect(tops.every((top, i) => i === 0 || top > tops[i - 1])).toBe(true);
    // Aucun défilement horizontal de la page.
    expect(await page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth)).toBeLessThanOrEqual(1);

    // Les conflits de la décennie passent dans le panneau de récit.
    await expect(page.locator('#ch-1990 .tl-panel-wars a[href^="/conflits/"]').first()).toBeVisible();

    // La barre des décennies colle sous l'en-tête pendant le défilement de la page.
    await page.evaluate(() => window.scrollTo({ top: document.getElementById('ch-1980').offsetTop, behavior: 'instant' }));
    await expect.poll(async () => (await page.locator('#tl-ruler').boundingBox()).y).toBeLessThan(140);
    await expect(page.locator('#tl-map .tl-map-decade[aria-current="true"]')).toHaveCount(1);
  });

  test("les appareils d'une année occupent toute la largeur de la colonne", async ({ page }) => {
    await page.goto('/timeline');
    await page.waitForSelector('.tl-map-decade', { timeout: 15000 });
    const plane = page.locator('#tl-chapters .tl-year-planes > li').first();
    await plane.scrollIntoViewIfNeeded();
    const widths = await plane.evaluate(li => ({
      card: li.querySelector('.tl-plane').getBoundingClientRect().width,
      column: li.parentElement.getBoundingClientRect().width,
    }));
    expect(widths.card).toBeGreaterThan(widths.column - 2);
  });
});

for (const [label, viewport] of [
  ['tablette en portrait', { width: 768, height: 1024 }],
  ["téléphone à l'horizontale", { width: 844, height: 390 }],
]) {
  test.describe(`Timeline — frise verticale (${label})`, () => {
    test.use({ viewport });

    test("la piste ne défile pas à l'horizontale et les chapitres s'empilent", async ({ page }) => {
      await page.goto('/timeline');
      await page.waitForSelector('.tl-map-decade', { timeout: 15000 });
      const overflowX = await page.locator('#tl-scroller').evaluate(el => el.scrollWidth - el.clientWidth);
      expect(overflowX).toBeLessThanOrEqual(1);
      const tops = await page.locator('#tl-chapters .tl-chapter')
        .evaluateAll(els => els.map(el => el.getBoundingClientRect().top + window.scrollY));
      expect(tops.every((top, i) => i === 0 || top > tops[i - 1])).toBe(true);
      expect(await page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth)).toBeLessThanOrEqual(1);
    });
  });
}
