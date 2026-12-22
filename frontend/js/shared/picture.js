/* Helper pour émettre des <picture> avec sources AVIF + WebP.
 * La source (.jpg/.png) reste la fallback pour vieux navigateurs + crawlers sociaux.
 * Si l'URL n'est pas un asset local convertible, on retombe sur un simple <img>.
 *
 * Les URL produites portent ?v= : le serveur sert alors les photos en cache
 * immuable d'un an (backend/middleware/static-files.js). La valeur est propre à
 * la photo — 1, ou l'empreinte de son contenu si elle a été remplacée sous le
 * même nom (photo-revisions.js, généré) — et non la version du site : une photo
 * inchangée reste en cache d'une version à l'autre. Même règle côté serveur :
 * backend/utils/photo-url.js. */
(function () {
  window.VH = window.VH || {};
  window.VH.shared = window.VH.shared || {};

  var LOCAL_IMG_RE = /^\/assets\/airplanes\/[^/?#]+\.(jpe?g|png)(\?.*)?$/i;
  var EXT_RE = /\.(jpe?g|png)(\?.*)?$/i;

  var PHOTO_NAME_RE = /^\/assets\/airplanes\/(?:m800\/|thumbs\/)?([^/?#]+)\.[a-z]+$/i;

  /* Ajoute ?v= à l'URL d'une photo locale qui n'a pas déjà de paramètres. */
  function withRevision(url) {
    var match = PHOTO_NAME_RE.exec(url || '');
    if (!match) return url;
    var revisions = window.VH.shared.photoRevisions || {};
    return url + '?v=' + (Object.prototype.hasOwnProperty.call(revisions, match[1]) ? revisions[match[1]] : '1');
  }

  function stripQuery(url) {
    return String(url || '').split('?')[0];
  }

  /* Retourne { avif, avifMedium, webp, fallback } si l'URL est un asset local
   * convertible, sinon null. avifMedium : version 800 px
   * (assets/airplanes/m800/, scripts/convert-images.js — PERF-001). */
  function getSources(url) {
    if (!url || typeof url !== 'string') return null;
    if (!LOCAL_IMG_RE.test(url)) return null;
    var base = url.replace(EXT_RE, '');
    var name = base.replace(/^\/assets\/airplanes\//, '');
    return {
      avif: withRevision(base + '.avif'),
      avifMedium: withRevision('/assets/airplanes/m800/' + name + '.avif'),
      webp: withRevision(base + '.webp'),
      fallback: withRevision(url)
    };
  }

  /* Génère un <picture> (ou <img> si URL non convertible) : fragment VH.html.
   *
   * attrs : { alt, width, height, loading, class, id, fetchpriority, sizes, ... }
   * La source AVIF propose la version 800 px et la photo pleine (srcset en
   * descripteurs w, PERF-001) ; attrs.sizes indique la largeur affichée
   * (défaut 100vw : jamais un choix plus lourd qu'avant, plus léger sur mobile).
   * L'attribut `class` est posé sur l'élément <img> final (pas sur <picture>),
   * pour conserver le styling existant qui cible `.aircraft-image img`.
   * Les gestionnaires `on*` sont ignorés : la CSP bloque tout gestionnaire en
   * ligne (le repli d'image passe par un écouteur `error` délégué). */
  function pictureHtml(url, attrs) {
    return renderPicture(url, getSources(url), attrs);
  }

  function renderPicture(url, sources, attrs) {
    attrs = attrs || {};
    var alt = attrs.alt != null ? attrs.alt : '';
    var extra = Object.keys(attrs)
      .filter(function (k) {
        return k !== 'alt' && k !== 'sizes' && !/^on/i.test(k) && attrs[k] != null && attrs[k] !== false;
      })
      .map(function (k) { return VH.html` ${k}="${attrs[k]}"`; });

    if (!sources) return VH.html`<img src="${url || ''}" alt="${alt}"${extra}>`;

    var avifSource = sources.avifMedium
      ? VH.html`<source type="image/avif" srcset="${sources.avifMedium} 800w, ${sources.avif} 1600w" sizes="${attrs.sizes || '100vw'}">`
      : VH.html`<source type="image/avif" srcset="${sources.avif}">`;
    return VH.html`<picture>${[
      avifSource,
      VH.html`<source type="image/webp" srcset="${sources.webp}">`,
      VH.html`<img src="${sources.fallback}" alt="${alt}"${extra}>`,
    ]}</picture>`;
  }

  /* Met à jour les srcset d'un <picture> existant autour d'une <img id="...">.
   * Utilisé pour la fiche détails (hero) et l'image du quiz de l'accueil, où
   * l'image est manipulée via DOM, pas via template string.
   *
   * Si le <picture> montre déjà la même photo (posée par le rendu serveur de
   * la fiche, éventuellement sous une autre version), on n'y touche pas :
   * changer le srcset relancerait le téléchargement de l'image LCP. */
  function applySourcesTo(imgEl, url) {
    if (!imgEl) return;
    var pic = imgEl.parentElement;
    var sources = getSources(url);
    var avifEl = pic && pic.querySelector && pic.querySelector('source[type="image/avif"]');
    var webpEl = pic && pic.querySelector && pic.querySelector('source[type="image/webp"]');

    if (sources) {
      var current = avifEl && avifEl.getAttribute('srcset');
      if (current && stripQuery(current) === stripQuery(sources.avif)) return;
      if (avifEl) avifEl.setAttribute('srcset', sources.avif);
      if (webpEl) webpEl.setAttribute('srcset', sources.webp);
      imgEl.src = sources.fallback;
    } else {
      if (avifEl) avifEl.removeAttribute('srcset');
      if (webpEl) webpEl.removeAttribute('srcset');
      imgEl.src = url || '';
    }
  }

  /* Vignette 320 px (scripts/convert-images.js → assets/airplanes/thumbs/) :
   * ~4 Ko au lieu de ~60 Ko, pour les listes à petite image. Seules les
   * sources AVIF / WebP pointent sur la vignette ; l'<img> garde la photo
   * pleine pour les navigateurs qui ne lisent aucun des deux formats.
   * Retourne null si l'URL n'est pas un asset local convertible. */
  function getThumbSources(url) {
    var sources = getSources(url);
    if (!sources) return null;
    var name = url.replace(/^\/assets\/airplanes\//, '').replace(EXT_RE, '');
    var base = '/assets/airplanes/thumbs/' + name;
    return { avif: withRevision(base + '.avif'), webp: withRevision(base + '.webp'), fallback: sources.fallback };
  }

  function thumbHtml(url, attrs) {
    return renderPicture(url, getThumbSources(url), attrs);
  }

  window.VH.shared.picture = {
    pictureHtml: pictureHtml,
    thumbHtml: thumbHtml,
    getSources: getSources,
    getThumbSources: getThumbSources,
    applySourcesTo: applySourcesTo,
    withRevision: withRevision
  };
})();
