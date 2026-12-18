/* VH.home.wall — « Des archives photographiques documentées ».
 *
 * Trois rangées de photos (licence documentée seulement, filtrées par
 * /api/home) qui glissent en boucle dans des sens opposés (CSS). Chaque
 * rangée est doublée pour que la boucle ne montre aucun raccord : la copie est
 * masquée aux lecteurs d'écran et sortie de l'ordre de tabulation. Photos en
 * <picture> AVIF 800 px / WebP, comme les cartes du site (VH.shared.picture). */
(function () {
  'use strict';

  const root = typeof window !== 'undefined' ? window : globalThis;
  root.VH = root.VH || {};
  root.VH.home = root.VH.home || {};

  const ROWS = 3;
  const SIZES = '(max-width: 48em) 13rem, 18rem';

  function data() { return root.VH.home.data; }

  function picture(photo, decorative) {
    const doc = root.document;
    const pic = doc.createElement('picture');
    const helper = root.VH.shared && root.VH.shared.picture;
    const sources = helper ? helper.getSources(photo.image_url) : null;
    if (sources) {
      const avif = doc.createElement('source');
      avif.type = 'image/avif';
      avif.srcset = sources.avifMedium + ' 800w, ' + sources.avif + ' 1600w';
      avif.sizes = SIZES;
      const webp = doc.createElement('source');
      webp.type = 'image/webp';
      webp.srcset = sources.webp;
      pic.append(avif, webp);
    }
    const img = doc.createElement('img');
    img.src = sources ? sources.fallback : photo.image_url;
    img.alt = decorative ? '' : photo.name;
    img.width = 480;
    img.height = 320;
    img.loading = 'lazy';
    img.decoding = 'async';
    pic.append(img);
    return pic;
  }

  function licence(value) {
    return /^public domain$/i.test(String(value || '').trim()) ? data().t('home.lp.public_domain') : value;
  }

  function tile(photo, decorative) {
    const { el } = data();
    const li = el('li');
    const link = el('a', 'lp-wall__item');
    link.href = photo.path;
    if (decorative) {
      li.setAttribute('aria-hidden', 'true');
      link.tabIndex = -1;
    }
    const cap = el('span', 'lp-wall__cap');
    cap.append(el('span', 'lp-wall__name', photo.name),
      el('span', 'lp-wall__credit', photo.image_credit + ' · ' + licence(photo.image_licence)));
    link.append(picture(photo, decorative), cap);
    li.append(link);
    return li;
  }

  function split(photos) {
    const size = Math.ceil(photos.length / ROWS);
    const rows = [];
    for (let i = 0; i < photos.length; i += size) rows.push(photos.slice(i, i + size));
    return rows;
  }

  /** @param {Array<object>} photos  /api/home → wall */
  function render(photos) {
    const doc = root.document;
    const host = doc.getElementById('lp-wall');
    const list = Array.isArray(photos) ? photos : [];
    if (!host) return;
    if (list.length < ROWS) {
      const section = host.closest('section');
      if (section) section.hidden = true;
      return;
    }
    host.replaceChildren(...split(list).map((row, i) => {
      const ul = data().el('ul', 'lp-wall__row');
      ul.dataset.dir = i % 2 ? 'rev' : 'fwd';
      ul.append(...row.map((p) => tile(p, false)), ...row.map((p) => tile(p, true)));
      return ul;
    }));
  }

  root.VH.home.wall = { render, split, licence };

  if (typeof module !== 'undefined' && module.exports) module.exports = root.VH.home.wall;
})();
