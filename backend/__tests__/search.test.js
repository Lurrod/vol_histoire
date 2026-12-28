/**
 * Tests unitaires — utils/search.js (normalisation de la saisie et tsquery)
 */

const { foldText, buildSearch } = require('../utils/search');

describe('foldText — même forme que search_fold() en base', () => {
  test.each([
    ['F-16', 'f 16'],
    ['F16', 'f 16'],
    ['MiG-21bis', 'mig 21 bis'],
    ['mirage2000', 'mirage 2000'],
    ['Étendard IV', 'etendard iv'],
    ['Kızılelma', 'kizilelma'],
    ['PZL Łoś', 'pzl los'],
    ['Œuvre, Ærø, Straße', 'oeuvre aero strasse'],
    ["Ra'am", 'ra am'],
  ])('%s → %s', (raw, expected) => {
    expect(foldText(raw)).toBe(expected);
  });

  test.each(['F/A-18', 'FA-18', 'F/A18', 'fa18', 'F-18', 'F18'])('« %s » désigne le F/A-18', (raw) => {
    expect(foldText(raw)).toBe('f 18');
  });

  test('un « FA » suivi d’un seul chiffre est une version, pas une désignation', () => {
    expect(foldText('Sea Harrier FA2')).toBe('sea harrier fa 2');
  });
});

describe('buildSearch — saisie simple', () => {
  test('mot incomplet → préfixe', () => {
    expect(buildSearch('mira')).toEqual({ web: 'mira', prefix: 'mira:*' });
  });

  test('seul le dernier mot devient un préfixe', () => {
    expect(buildSearch('mirage 20')).toEqual({ web: 'mirage 20', prefix: 'mirage & 20:*' });
  });

  test.each(['F-16', 'F16', 'f16'])('« %s » : lettre et chiffre se suivent', (raw) => {
    expect(buildSearch(raw)).toEqual({ web: '"f 16"', prefix: 'f <-> 16:*' });
  });

  // « f 22 » cherchait « f » et « 22 » n'importe où dans la fiche : le Mirage
  // 2000 sortait. Un sigle court suivi d'un nombre est une désignation.
  test.each([
    ['f 22', '"f 22"', 'f <-> 22:*'],
    ['MiG 21', '"mig 21"', 'mig <-> 21:*'],
    ['yak 3 u', '"yak 3" u', 'yak <-> 3 & u:*'],
    ['f 16c inde', '"f 16 c" inde', 'f <-> 16 <-> c & inde:*'],
    ['chasseur su 27', 'chasseur "su 27"', 'chasseur & su <-> 27:*'],
  ])('« %s » : sigle et numéro séparés d’une espace restent ensemble', (raw, web, prefix) => {
    expect(buildSearch(raw)).toEqual({ web, prefix });
  });

  test.each([
    ['rafale 2', 'rafale 2'],
    ['en 1991', 'en 1991'],
    ['opéra 3', 'opera 3'],
  ])('« %s » : ni un mot ordinaire ni une année ne forment une désignation', (raw, web) => {
    expect(buildSearch(raw).web).toBe(web);
  });

  test.each([
    ['chasseur de 5e génération', 'chasseur & de & 5 <-> e & generation:*'],
    ['fighter of 5th generation', 'fighter & of & 5 <-> th & generation:*'],
    ['le 747', 'le & 747:*'],
    ['Avion en 3', 'avion & en & 3:*'],
  ])('« %s » : un mot de liaison n’est pas un sigle', (raw, prefix) => {
    expect(buildSearch(raw).prefix).toBe(prefix);
  });

  test.each([['la 15', 'la <-> 15:*'], ['An 2', 'an <-> 2:*']])('« %s » reste une désignation (Lavotchkine, Antonov)', (raw, prefix) => {
    expect(buildSearch(raw).prefix).toBe(prefix);
  });

  test('désignation au milieu de la saisie', () => {
    expect(buildSearch('A-37 Dragonf')).toEqual({ web: '"a 37" dragonf', prefix: 'a <-> 37 & dragonf:*' });
  });

  test('« F/A 18 » avec une espace reste une seule désignation', () => {
    expect(buildSearch('F/A 18')).toEqual({ web: '"f 18"', prefix: 'f <-> 18:*' });
  });

  test.each([['FA-1', 'fa <-> 1:*'], ['F/A-1', 'f <-> a <-> 1:*'], ['F/A 1', 'f <-> a <-> 1:*']])(
    '« %s », en cours de frappe : FA-1… ou F/A-18', (raw, literal) => {
      expect(buildSearch(raw).prefix).toBe(`(${literal} | f <-> 1:*)`);
      expect(buildSearch(`chasseur ${raw}`).prefix).toBe(`chasseur & (${literal} | f <-> 1:*)`);
    });

  test("n'injecte aucun opérateur de tsquery venu de la saisie", () => {
    const { web, prefix } = buildSearch("rafale & !mirage | (f:*) 'x'");
    expect(web).toBe('rafale mirage f x');
    expect(prefix).toBe('rafale & mirage & f & x:*');
  });

  test('un tiret interne n’est pas une exclusion', () => {
    expect(buildSearch('su-2').prefix).toBe('su <-> 2:*');
  });

  test('saisie sans caractère alphanumérique → aucune requête', () => {
    expect(buildSearch('--- !!')).toEqual({ web: '', prefix: null });
    expect(buildSearch('   ')).toEqual({ web: '', prefix: null });
    expect(buildSearch(undefined)).toEqual({ web: '', prefix: null });
  });

  test('les autres écritures passent telles quelles', () => {
    expect(buildSearch('МиГ')).toEqual({ web: 'миг', prefix: 'миг:*' });
  });
});

describe('buildSearch — syntaxe websearch : pas de préfixe', () => {
  test.each([
    ['"mirage 2000"', '"mirage 2000"'],
    ['"F-16', '"f 16"'],
    ['rafale -mirage', 'rafale -mirage'],
    ['rafale -F-16', 'rafale -"f 16"'],
    ['rafale -"Mirage F1"', 'rafale -"mirage f 1"'],
    ['B52 or Tu95', '"b 52" or "tu 95"'],
    ['rafale -', 'rafale'],
    ['chasseur -mig 21', 'chasseur -"mig 21"'],
    ['mig 29 or 31', '"mig 29" or 31'],
  ])('%s → %s', (raw, web) => {
    expect(buildSearch(raw).web).toBe(web);
  });

  test('exclusion, phrase et alternative coupent le préfixe', () => {
    expect(buildSearch('"mirage 2000"').prefix).toBeNull();
    expect(buildSearch('rafale -mirage').prefix).toBeNull();
    expect(buildSearch('rafale or mirage').prefix).toBeNull();
  });

  test('un « or » entre guillemets n’est pas un opérateur', () => {
    expect(buildSearch('"or" -x').web).toBe('"or" -x');
  });
});
