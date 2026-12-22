'use strict';

// Codes à 6 chiffres envoyés par email : émission et recherche du compte
// concerné, communs à l'inscription, à l'activation et à la réinitialisation.

const { isValidEmail } = require('../../validators');
const { withTransaction } = require('../../db');
const usersRepo = require('../../repositories/users');
const emailTokensRepo = require('../../repositories/email-tokens');

// Durées de validité des codes (rappelées dans les emails).
const VERIFY_CODE_TTL_MS = 30 * 60 * 1000;
const RESET_CODE_TTL_MS = 15 * 60 * 1000;

/**
 * Remplace le code ouvert du même type pour l'utilisateur par un nouveau.
 * @returns {Promise<string>} le code à 6 chiffres (en clair, pour l'email)
 */
async function issueEmailCode(ctx, userId, type, ttlMs) {
  const code = emailTokensRepo.generateCode();
  const expiresAt = new Date(Date.now() + ttlMs);
  await withTransaction(ctx.getPool(), (client) =>
    emailTokensRepo.replaceOpen(client, { userId, type, code, expiresAt })
  );
  return code;
}

function normalizeEmail(value) {
  return typeof value === 'string' ? value.trim().toLowerCase() : null;
}

/**
 * Compte concerné par un code : 'verify' vise un compte pas encore activé,
 * 'reset' un compte activé. null sinon (même réponse qu'un code faux).
 */
async function findCodeOwner(ctx, email, type) {
  if (!email || !isValidEmail(email)) return null;
  const user = await usersRepo.findMailRecipient(ctx.getPool(), email);
  if (!user) return null;
  if (type === 'verify' && user.email_verified) return null;
  if (type === 'reset' && !user.email_verified) return null;
  return user;
}

module.exports = { VERIFY_CODE_TTL_MS, RESET_CODE_TTL_MS, issueEmailCode, normalizeEmail, findCodeOwner };
