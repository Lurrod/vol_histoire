/**
 * Tests unitaires — frontend/js/shared/html.js : gabarit VH.html, seul
 * passage admis par le lint vers innerHTML et insertAdjacentHTML.
 */
const fs = require('fs');
const path = require('path');

const html = require('../js/shared/html');

const JS = path.join(__dirname, '..', 'js');
const text = (fragment) => String(fragment);

function mount(fragment) {
  const box = document.createElement('div');
  box.innerHTML = fragment;
  return box;
}

describe('VH.html — échappement', () => {
  test('les cinq caractères sensibles sont échappés, une seule fois', () => {
    expect(text(html`<p>${'"\'<>&'}</p>`)).toBe('<p>&quot;&#39;&lt;&gt;&amp;</p>');
    expect(mount(html`<p>${'R&D &amp; « 5 < 6 »'}</p>`).textContent).toBe('R&D &amp; « 5 < 6 »');
  });

  test('attribut entre guillemets : la valeur ne peut pas en sortir', () => {
    const value = '" onclick="alert(1)" x=\'><script>';
    const a = mount(html`<a title="${value}">x</a>`).firstChild;
    expect(a.getAttributeNames()).toEqual(['title']);
    expect(a.getAttribute('title')).toBe(value);
  });

  test('aucune interpolation : le texte du gabarit, séquences \\u comprises', () => {
    expect(text(html`<b>a\u00a0b</b>`)).toBe('<b>a\u00a0b</b>');
    expect(text(html``)).toBe('');
  });

  test('une chaîne qui ressemble à un fragment reste du texte', () => {
    expect(text(html`${'<b>gras</b>'}`)).toBe('&lt;b&gt;gras&lt;/b&gt;');
    // Fragment converti en chaîne (concaténation, join) : échappé à son tour.
    expect(text(html`${html`<b>1</b>` + ''}`)).toBe('&lt;b&gt;1&lt;/b&gt;');
  });

  test('objet { toString } forgé, copie ou héritier d’un fragment : échappés', () => {
    const real = html`<b>1</b>`;
    const forged = [
      { toString: () => '<img src=x onerror=alert(1)>' },
      JSON.parse('{"text":"<img>","trusted":true,"__proto__":{}}'),
      Object.assign(Object.create(Object.getPrototypeOf(real)), { toString: () => '<img>' }),
      Object.create(real, { toString: { value: () => '<img>' } }),
    ];
    forged.forEach((value) => expect(mount(html`${value}`).children).toHaveLength(0));
  });

  test('un fragment est figé', () => {
    const fragment = html`<b>1</b>`;
    expect(Object.isFrozen(fragment)).toBe(true);
    expect(() => { 'use strict'; fragment.toString = () => '<img>'; }).toThrow(TypeError);
  });
});

describe('VH.html — composition', () => {
  test('fragments imbriqués insérés tels quels, données échappées à chaque niveau', () => {
    const item = (name) => html`<li>${name}</li>`;
    expect(text(html`<ul>${item('A&B')}${html`${item('<C>')}`}</ul>`))
      .toBe('<ul><li>A&amp;B</li><li>&lt;C&gt;</li></ul>');
  });

  test('tableaux : traités élément par élément, joints sans séparateur, imbriqués compris', () => {
    expect(text(html`${['<a>', html`<b>1</b>`, null, [0, html`<i></i>`]]}`)).toBe('&lt;a&gt;<b>1</b>0<i></i>');
    expect(text(html`<ul>${[]}</ul>`)).toBe('<ul></ul>');
  });

  test('null, undefined et false ne donnent rien ; 0, NaN et true s’affichent', () => {
    expect(text(html`[${null}${undefined}${false}${''}]`)).toBe('[]');
    expect(text(html`[${0}|${NaN}|${true}]`)).toBe('[0|NaN|true]');
  });

  test('s’affecte à innerHTML et insertAdjacentHTML', () => {
    const box = mount(html`<p>${1}</p>`);
    box.insertAdjacentHTML('beforeend', html`<p>${2}</p>`);
    expect(box.innerHTML).toBe('<p>1</p><p>2</p>');
  });
});

describe('VH.html.trusted', () => {
  test('insère la chaîne telle quelle ; null et undefined donnent un fragment vide', () => {
    expect(text(html`<p>${html.trusted('<b>1</b>')}</p>`)).toBe('<p><b>1</b></p>');
    expect(text(html.trusted(null))).toBe('');
    expect(text(html.trusted(undefined))).toBe('');
  });

  /* Chaque appel contourne l'échappement : en ajouter un se décide ici, avec
   * sa justification en commentaire au-dessus de l'appel. */
  test('appels limités aux sources déjà sûres, chacun justifié', () => {
    const calls = {};
    fs.readdirSync(JS, { recursive: true })
      .map((file) => String(file).replace(/\\/g, '/'))
      .filter((file) => file.endsWith('.js') && !/^(dist|vendor)\//.test(file) && file !== 'shared/html.js')
      .forEach((file) => {
        const lines = fs.readFileSync(path.join(JS, file), 'utf8').split(/\r?\n/);
        lines.forEach((line, i) => {
          if (!/\.trusted\(/.test(line)) return;
          calls[file] = (calls[file] || 0) + 1;
          expect(lines.slice(Math.max(0, i - 2), i).join('\n')).toMatch(/\/\/ trusted : /);
        });
      });
    expect(calls).toEqual({
      'i18n.js': 1, // sortie de DOMPurify
      'nations-map.js': 1, // SVG de la carte, versionné avec le site
      'utils.js': 1, // sortie de DOMPurify (safeSetHTML)
    });
  });
});

describe('VH.html — bundle', () => {
  test('chargé dans app.min.js avant tous les autres modules qui l’utilisent', () => {
    const build = fs.readFileSync(path.join(JS, '..', '..', 'scripts', 'build-js.js'), 'utf8');
    const app = build.slice(build.indexOf("'app.min.js': ["), build.indexOf("'icons.min.js': ["));
    const files = [...app.matchAll(/^\s+'([^']+\.js)',/gm)].map((m) => m[1]);
    expect(files.slice(0, 2)).toEqual(['app-version.js', 'shared/html.js']);
    expect(files).toContain('utils.js'); // escapeHtml
  });
});
