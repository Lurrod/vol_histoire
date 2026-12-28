/* Code pays ISO 3166-1 alpha-3 → alpha-2 (nom des drapeaux dans /assets/flags)
 *
 * Doit couvrir tous les codes de la table `countries` : une entrée manquante
 * ne casse rien, elle fait juste disparaître le drapeau de la carte sans le
 * moindre signal. Les vingt nations ouvertes depuis la v4.4.6 étaient dans ce
 * cas. Après tout ajout de pays dans db.sql, compléter cette table.
 *
 * Deux entités disparues n'ont pas de drapeau propre : la Tchécoslovaquie
 * prend celui de la Tchéquie (identique), la Yougoslavie celui de la Serbie.
 */
window.VH = window.VH || {};
window.VH.shared = window.VH.shared || {};
window.VH.shared.ALPHA3_TO_ALPHA2 = {
  AFG: 'af', ARE: 'ae', ARG: 'ar', AUS: 'au', BRA: 'br', CAN: 'ca',
  CHE: 'ch', CHL: 'cl', CHN: 'cn', CSK: 'cz', DEU: 'de',
  DZA: 'dz', EGY: 'eg', ESP: 'es', FIN: 'fi', FLK: 'fk',
  FRA: 'fr', GBR: 'gb', IDN: 'id', IND: 'in', IRN: 'ir',
  IRQ: 'iq', ISR: 'il', ITA: 'it', JPN: 'jp', KOR: 'kr',
  LBN: 'lb', LBY: 'ly', NLD: 'nl', PAK: 'pk', POL: 'pl',
  ROK: 'kr', ROU: 'ro', RUS: 'ru', SWE: 'se', SYR: 'sy',
  TUR: 'tr', TWN: 'tw', UKR: 'ua', USA: 'us', VNM: 'vn',
  BGR: 'bg', DNK: 'dk', BEL: 'be', THA: 'th',
  NZL: 'nz', SRB: 'rs', YUG: 'rs', ZAF: 'za',
  AGO: 'ao', ALB: 'al', AUT: 'at', AZE: 'az', BFA: 'bf', BGD: 'bd',
  BHR: 'bh', BLR: 'by', BOL: 'bo', BTN: 'bt', BWA: 'bw', CAF: 'cf',
  CIV: 'ci', CMR: 'cm', COD: 'cd', COG: 'cg', COL: 'co', CPV: 'cv',
  CUB: 'cu', CZE: 'cz', DDR: 'dd', DJI: 'dj', DOM: 'do', ECU: 'ec',
  ERI: 'er', ETH: 'et', GAB: 'ga', GHA: 'gh', GIN: 'gn', GNB: 'gw',
  GRC: 'gr', GTM: 'gt', GUY: 'gy', HND: 'hn', HRV: 'hr', HTI: 'ht',
  HUN: 'hu', IRL: 'ie', JOR: 'jo', KAZ: 'kz', KEN: 'ke', KGZ: 'kg',
  KHM: 'kh', KWT: 'kw', LAO: 'la', LKA: 'lk', MAR: 'ma', MDA: 'md',
  MDG: 'mg', MDV: 'mv', MEX: 'mx', MLI: 'ml', MMR: 'mm', MNG: 'mn',
  MOZ: 'mz', MUS: 'mu', MWI: 'mw', MYS: 'my', NER: 'ne', NGA: 'ng',
  NOR: 'no', OMN: 'om', PAN: 'pa', PER: 'pe', PHL: 'ph', PRK: 'kp',
  PRT: 'pt', QAT: 'qa', RWA: 'rw', SAU: 'sa', SDN: 'sd', SEN: 'sn',
  SGP: 'sg', SLV: 'sv', SOM: 'so', SVK: 'sk', SYC: 'sc', TCD: 'td',
  TGO: 'tg', TKM: 'tm', TUN: 'tn', TZA: 'tz', UGA: 'ug', URY: 'uy',
  UZB: 'uz', VEN: 've', VNS: 'vns', XKX: 'xk', YEM: 'ye', YMD: 'ymd',
  ZMB: 'zm', ZWE: 'zw',
  ARM: 'am', ATG: 'ag', BDI: 'bi', BEN: 'bj', BIH: 'ba', BLZ: 'bz',
  BRN: 'bn', COM: 'km', CRI: 'cr', CYP: 'cy', EST: 'ee', GEO: 'ge',
  GMB: 'gm', GNQ: 'gq', JAM: 'jm', LBR: 'lr', LSO: 'ls', LTU: 'lt',
  LUX: 'lu', LVA: 'lv', MKD: 'mk', MLT: 'mt', MNE: 'me', MRT: 'mr',
  NAM: 'na', NIC: 'ni', NPL: 'np', PNG: 'pg', PRY: 'py', SLB: 'sb',
  SLE: 'sl', SSD: 'ss', SUR: 'sr', SVN: 'si', SWZ: 'sz', TJK: 'tj',
};
