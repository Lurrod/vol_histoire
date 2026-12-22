'use strict';
const crypto = require('crypto');
const { rateLimit, ipKeyGenerator } = require('express-rate-limit');

const MINUTE_MS = 60 * 1000;
const DAY_MS = 24 * 60 * MINUTE_MS;

// -----------------------------------------------------------------------------
// Rate-limiter (express-rate-limit)
// -----------------------------------------------------------------------------
// Store mémoire par défaut (instance unique). Si REDIS_URL est défini,
// app.initRedis() (appelé depuis server.js avant listen) remplace les stores
// par des RedisStore pour le scaling horizontal (useRedis ci-dessous).
// -----------------------------------------------------------------------------
const LIMITER_DEFS = [
  { key: 'register',      max: 10,  msg: "Trop de tentatives d'inscription, réessayez dans 15 minutes." },
  { key: 'login',         max: 20,  msg: 'Trop de tentatives de connexion, réessayez dans 15 minutes.' },
  { key: 'global',        max: 200, msg: 'Trop de requêtes, réessayez plus tard.' },
  { key: 'refresh',       max: 30,  msg: 'Trop de tentatives de rafraîchissement, réessayez dans 15 minutes.' },
  // Saisie d'un code reçu par email (vérification, activation, nouveau mot de
  // passe, changement d'adresse) : un parcours réussi en consomme deux, une
  // faute de frappe un de plus. Chaque code a en outre son propre plafond
  // d'essais (repositories/email-tokens.js).
  { key: 'code',          max: 15,  msg: 'Trop de tentatives, réessayez dans 15 minutes.' },
  { key: 'email',         max: 3,   msg: 'Trop de demandes, réessayez dans 15 minutes.' },
  { key: 'contact',       max: 5,   msg: 'Trop de messages envoyés, réessayez dans 15 minutes.' },
  // Image de partage : du calcul à chaque image nouvelle (routes/share-image.js).
  { key: 'shareImage',    max: 120, msg: 'Trop de requêtes, réessayez plus tard.' },
  // Une page en défaut peut envoyer plusieurs rapports CSP par chargement.
  { key: 'cspReport',     max: 60,  msg: 'Trop de rapports, réessayez plus tard.' },
  // Export des données personnelles (LEGAL-011) : requête rare et coûteuse.
  { key: 'dataExport',    max: 10,  msg: "Trop de demandes d'export, réessayez dans 15 minutes." },
  // « Se déconnecter de tous les appareils » : action rare, qui écrit en base.
  { key: 'sessions',      max: 10,  msg: 'Trop de demandes, réessayez dans 15 minutes.' },
  // Vérification du mot de passe actuel (changement d'adresse ou de mot de
  // passe, suppression du compte, SEC-005) : seuls les échecs comptent, par
  // compte connecté (le limiteur est monté après authorize).
  { key: 'currentPassword', max: 10, msg: 'Trop de tentatives, réessayez dans 15 minutes.', perUser: true, failuresOnly: true },
  // Demande de changement d'adresse par le titulaire : chaque demande envoie
  // un mail à une adresse choisie par le compte (avec son nom dedans). Sans
  // plafond par compte, un compte pouvait faire envoyer ~200 mails par IP et
  // par quart d'heure à des inconnus. Réussites comprises, par compte.
  { key: 'emailChange', max: 3, msg: "Trop de demandes de changement d'adresse, réessayez dans 15 minutes.", perUser: true, appliesTo: isSelfEmailChange },
  // Plafonds par DESTINATAIRE (SEC-001) : les limites ci-dessus portent sur
  // l'IP ou le compte ; depuis plusieurs IP, on pouvait inonder une boîte et
  // annuler sans cesse le code en cours de son titulaire. Un envoi par minute
  // et cinq par jour, par adresse et par usage. La clé est l'adresse demandée,
  // que le compte existe ou non : un 429 n'apprend rien sur les inscrits.
  ...recipientDefs('activationMail'),
  ...recipientDefs('resetMail'),
  ...recipientDefs('emailChangeMail', isSelfEmailChange),
];

/** Les deux plafonds d'un usage : `<usage>Minute` et `<usage>Day`. */
function recipientDefs(usage, appliesTo = hasEmail) {
  return [
    { key: `${usage}Minute`, max: 1, windowMs: MINUTE_MS, perRecipient: true, appliesTo,
      msg: 'Un message vient déjà d\'être envoyé à cette adresse. Patientez une minute avant d\'en demander un autre.' },
    { key: `${usage}Day`, max: 5, windowMs: DAY_MS, perRecipient: true, appliesTo,
      msg: 'Trop de messages envoyés à cette adresse aujourd\'hui. Réessayez demain ou écrivez-nous.' },
  ];
}

/** Adresse demandée, normalisée comme dans les routes ; '' si absente. */
function recipientOf(req) {
  const email = req.body && req.body.email;
  return typeof email === 'string' ? email.trim().toLowerCase() : '';
}

function hasEmail(req) {
  return recipientOf(req) !== '';
}

/**
 * Clé d'un destinataire : empreinte, pour ne pas ranger d'adresse dans Redis.
 * nom+1@… et nom+2@… arrivent dans la même boîte : une seule clé.
 */
function recipientKey(req) {
  const mailbox = recipientOf(req).replace(/\+[^@]*(?=@)/, '');
  return `mail:${crypto.createHash('sha256').update(mailbox).digest('hex')}`;
}

/**
 * Demande du titulaire portant une nouvelle adresse (PUT /users/:id).
 * L'adresse actuelle (portée par le jeton) renvoyée telle quelle n'envoie
 * aucun message : elle ne compte pas.
 */
function isSelfEmailChange(req) {
  const email = recipientOf(req);
  return email !== '' && req.user != null && String(req.user.id) === String(req.params.id)
    && email !== String(req.user.email || '').toLowerCase();
}

function clientKey(req, perUser) {
  // ipKeyGenerator normalise les IPv6 (sinon v8 bloque au boot : ERR_ERL_KEY_GEN_IPV6).
  return perUser && req.user && req.user.id != null ? `user:${req.user.id}` : ipKeyGenerator(req.ip);
}

function buildLimiter({
  max, msg, windowMs = 15 * MINUTE_MS, perUser = false, perRecipient = false, failuresOnly = false, appliesTo = null,
}, store) {
  return rateLimit({
    windowMs,
    // v8 a renommé `max` → `limit` ; on garde un alias pour la lisibilité.
    limit: max,
    message: { message: msg },
    standardHeaders: true,
    legacyHeaders: false,
    keyGenerator: (req) => (perRecipient ? recipientKey(req) : clientKey(req, perUser)),
    // Demande refusée (champ invalide, mot de passe faux) : rien n'est parti,
    // l'essai est rendu. Pas par skipFailedRequests, qui le rend aussi quand le
    // client coupe la connexion avant la réponse : le message, lui, part.
    ...(perRecipient ? { skipSuccessfulRequests: true, requestWasSuccessful: (req, res) => res.statusCode >= 400 } : {}),
    // failuresOnly : seul un refus du mot de passe actuel (403) compte ; une
    // erreur de validation (400), un conflit (409) ou un 404 ne doivent pas
    // bloquer les modifications de profil.
    ...(failuresOnly ? { skipSuccessfulRequests: true, requestWasSuccessful: (req, res) => res.statusCode !== 403 } : {}),
    // appliesTo : le limiteur ne compte que les requêtes concernées.
    skip: (req) => process.env.NODE_ENV === 'test' || (appliesTo !== null && !appliesTo(req)),
    ...(store ? { store } : {}),
  });
}

/**
 * Crée les limiteurs de l'application. Chaque limiteur exposé est un wrapper
 * stable qui délègue à l'implémentation courante : useRedis() peut ainsi
 * remplacer le store après le montage des routes.
 * @returns {{ limiters: Object<string, Function>, useRedis: (client: object) => number }}
 */
function createRateLimiters() {
  const impl = {};
  LIMITER_DEFS.forEach((d) => { impl[d.key] = buildLimiter(d); });
  const limiters = {};
  LIMITER_DEFS.forEach((d) => {
    limiters[d.key] = (req, res, next) => impl[d.key](req, res, next);
  });

  function useRedis(client) {
    const { RedisStore } = require('rate-limit-redis');
    LIMITER_DEFS.forEach((d) => {
      impl[d.key] = buildLimiter(d, new RedisStore({
        sendCommand: (...args) => client.call(...args),
        prefix: `vdh:rl:${d.key}:`,
      }));
    });
    return LIMITER_DEFS.length;
  }

  return { limiters, useRedis };
}

module.exports = { createRateLimiters, LIMITER_DEFS };
