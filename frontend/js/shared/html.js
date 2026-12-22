/* VH.html — gabarit HTML qui échappe toujours.
 *
 *   el.innerHTML = VH.html`<li>${nom}</li>`;
 *   el.innerHTML = VH.html`<ul>${noms.map((n) => VH.html`<li>${n}</li>`)}</ul>`;
 *
 * Chaque valeur interpolée passe par escapeHtml (utils.js), sauf un fragment
 * produit par ce même gabarit, inséré tel quel. Un tableau est traité élément
 * par élément puis joint sans séparateur. null, undefined et false ne donnent
 * rien ; 0 s'affiche.
 *
 * Le résultat est un objet (toString() rend le HTML), pas une chaîne :
 *   - pas de .join('') sur des fragments ni de « + » : la chaîne obtenue
 *     serait échappée à l'insertion suivante ;
 *   - un fragment vide reste vrai : tester la donnée, pas le fragment ;
 *   - pour un attribut à deux états (aria-pressed…), écrire String(actif) :
 *     false seul donnerait un attribut vide.
 *
 * C'est la seule étiquette que le lint admet dans innerHTML et
 * insertAdjacentHTML (eslint.config.mjs, taggedTemplates).
 */
(function () {
  window.VH = window.VH || {};

  // Contenu rangé hors de l'objet : un fragment se reconnaît à sa présence
  // ici, qu'aucune donnée (réponse d'API, objet { toString }) ne peut imiter.
  const contents = new WeakMap();

  class Fragment {
    constructor(text) {
      contents.set(this, text);
      Object.freeze(this);
    }

    toString() {
      return contents.get(this);
    }
  }

  function render(value) {
    if (value == null || value === false) return '';
    if (Array.isArray(value)) return value.map(render).join('');
    return contents.has(value) ? contents.get(value) : escapeHtml(value);
  }

  function html(strings, ...values) {
    return new Fragment(strings.reduce((out, part, i) => out + render(values[i - 1]) + part));
  }

  /**
   * Échappatoire : insère une chaîne HTML telle quelle. Réservée à ce qui est
   * déjà assaini (DOMPurify) ou versionné avec le site ; chaque appel porte sa
   * justification et figure dans la liste de __tests__/html.test.js.
   */
  html.trusted = (text) => new Fragment(text == null ? '' : String(text));

  window.VH.html = html;

  // Export conditionnel pour les tests unitaires (Node.js / jsdom)
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = html;
  }
})();
