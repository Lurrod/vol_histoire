'use strict';

const bcrypt = require('bcryptjs');
const { isValidEmail, isValidPassword } = require('../../validators');
const logger = require('../../logger');
const { withTransaction } = require('../../db');
const usersRepo = require('../../repositories/users');
const emailTokensRepo = require('../../repositories/email-tokens');
const refreshTokensRepo = require('../../repositories/refresh-tokens');
const {
  VERIFY_CODE_TTL_MS, RESET_CODE_TTL_MS, issueEmailCode, normalizeEmail, findCodeOwner,
} = require('./email-codes');

const CODE_TYPES = ['verify', 'reset'];
const INVALID_CODE = { message: 'Code invalide ou expiré', code: 'CODE_INVALID' };
const PASSWORD_RULE = 'Mot de passe invalide (8-128 caractères, 1 majuscule, 1 minuscule, 1 chiffre)';

// POST /api/auth/check-code { email, type, code } — Étape « code » de la
// page de connexion, avant le choix du mot de passe : le code est vérifié
// sans être consommé. Un code faux compte un essai (plafond par code).
// Réponse identique pour un compte inconnu, un code expiré ou faux.
async function checkCode(ctx, req, res) {
  const { type, code } = req.body;
  if (!CODE_TYPES.includes(type)) {
    return res.status(400).json({ message: 'Type de code invalide' });
  }
  const user = await findCodeOwner(ctx, normalizeEmail(req.body.email), type);
  const result = user
    ? await withTransaction(ctx.getPool(), (client) =>
      emailTokensRepo.checkCode(client, { userId: user.id, type, code }))
    : { ok: false };
  if (!result.ok) return res.status(400).json(INVALID_CODE);
  res.json({ message: 'Code valide' });
}

// POST /api/auth/verify-email { email, code, password } — Activer le compte.
// Le titulaire de la boîte choisit ici le mot de passe actif : personne
// d'autre ne le connaît, même si un tiers a inscrit son adresse.
async function verifyEmail(ctx, req, res) {
  const { code, password } = req.body;
  if (!password || !isValidPassword(password)) {
    return res.status(400).json({ message: PASSWORD_RULE });
  }
  // Haché avant de chercher le compte (SEC-001) : sinon une adresse
  // inconnue répondait aussitôt et une adresse inscrite après le bcrypt
  // (plusieurs centaines de ms), ce qui trahissait l'existence du compte.
  const hashedPassword = await bcrypt.hash(password, 12);
  const email = normalizeEmail(req.body.email);
  const user = await findCodeOwner(ctx, email, 'verify');
  if (!user) return res.status(400).json(INVALID_CODE);

  const activated = await withTransaction(ctx.getPool(), async (client) => {
    const result = await emailTokensRepo.checkCode(client, { userId: user.id, type: 'verify', code, consume: true });
    if (!result.ok) return false;
    await usersRepo.activateWithPassword(client, user.id, hashedPassword);
    await refreshTokensRepo.revokeAllForUser(client, user.id);
    return true;
  });
  if (!activated) return res.status(400).json(INVALID_CODE);

  // Email de bienvenue (non bloquant) : le compte est activé, un échec
  // d'envoi, immédiat ou différé, ne doit pas changer la réponse.
  try {
    ctx.mailer.sendWelcomeEmail(email, user.name).catch(err =>
      logger.warn('Échec envoi email bienvenue', { error: err.message, userId: user.id })
    );
  } catch (err) {
    logger.warn('Échec envoi email bienvenue', { error: err.message, userId: user.id });
  }

  res.json({ message: 'Compte activé. Vous pouvez maintenant vous connecter.' });
}

// POST /api/auth/confirm-email-change { code } — Appliquer un changement
// d'adresse demandé depuis les paramètres. Le code n'est envoyé qu'à la
// nouvelle adresse : le saisir prouve qu'on la contrôle. Session requise :
// le code appartient au compte connecté.
async function confirmEmailChange(ctx, req, res) {
  const userId = req.user.id;
  try {
    const newEmail = await withTransaction(ctx.getPool(), async (client) => {
      const result = await emailTokensRepo.checkCode(client, { userId, type: 'email', code: req.body.code, consume: true });
      if (!result.ok || !result.new_email) return null;
      await usersRepo.applyEmailChange(client, userId, result.new_email);
      await refreshTokensRepo.revokeAllForUser(client, userId);
      // Un code de réinitialisation envoyé à l'ancienne adresse ne doit plus
      // ouvrir le compte.
      await emailTokensRepo.closeAllOpen(client, userId);
      return result.new_email;
    });
    if (!newEmail) return res.status(400).json(INVALID_CODE);
    res.json({ message: 'Adresse email modifiée. Reconnectez-vous avec votre nouvelle adresse.', email: newEmail });
  } catch (error) {
    // Adresse prise entre la demande et la confirmation : seul le titulaire
    // de la nouvelle boîte (qui a reçu le code) voit ce message.
    if (error.code === '23505') {
      return res.status(409).json({ message: 'Cette adresse est déjà utilisée par un autre compte', code: 'EMAIL_TAKEN' });
    }
    const entry = logger.error('Erreur confirmation changement email', { error: error.message, route: 'POST /auth/confirm-email-change' });
    res.status(500).json({ message: 'Erreur interne du serveur', errorId: entry.errorId });
  }
}

// POST /api/auth/resend-verification — Renvoyer un code d'activation
// try/catch manuel : la réponse est envoyée avant le traitement async (sécurité)
async function resendVerification(ctx, req, res) {
  const email = normalizeEmail(req.body.email);
  if (!email || !isValidEmail(email)) {
    return res.status(400).json({ message: 'Email invalide' });
  }

  // Réponse identique quelle que soit l'existence du compte (sécurité)
  res.json({ message: 'Si un compte non activé existe, un code vient d\'être envoyé.' });

  try {
    const user = await findCodeOwner(ctx, email, 'verify');
    if (!user) return;
    const verifyCode = await issueEmailCode(ctx, user.id, 'verify', VERIFY_CODE_TTL_MS);
    await ctx.mailer.sendVerificationEmail(email, verifyCode);
  } catch (err) {
    logger.error('Erreur resend-verification', { error: err.message, route: 'POST /resend-verification' });
  }
}

// POST /api/auth/forgot-password — Demander un code de réinitialisation
// try/catch manuel : même pattern que resend-verification
async function forgotPassword(ctx, req, res) {
  const email = normalizeEmail(req.body.email);
  if (!email || !isValidEmail(email)) {
    return res.status(400).json({ message: 'Email invalide' });
  }

  // Réponse identique quelle que soit l'existence du compte (sécurité)
  res.json({ message: 'Si un compte existe, un code de réinitialisation vient d\'être envoyé.' });

  try {
    const user = await findCodeOwner(ctx, email, 'reset');
    if (!user) return;
    const resetCode = await issueEmailCode(ctx, user.id, 'reset', RESET_CODE_TTL_MS);
    await ctx.mailer.sendPasswordResetEmail(email, user.name, resetCode);
  } catch (err) {
    logger.error('Erreur forgot-password', { error: err.message, route: 'POST /forgot-password' });
  }
}

// POST /api/auth/reset-password { email, code, password } — Nouveau mot de
// passe. Toutes les sessions sont coupées, les access tokens déjà émis
// refusés (token_version).
async function resetPassword(ctx, req, res) {
  const { code, password } = req.body;
  if (!password || !isValidPassword(password)) {
    return res.status(400).json({ message: PASSWORD_RULE });
  }
  // Même travail que l'adresse corresponde ou non à un compte (SEC-001).
  const hashedPassword = await bcrypt.hash(password, 12);
  const user = await findCodeOwner(ctx, normalizeEmail(req.body.email), 'reset');
  if (!user) return res.status(400).json(INVALID_CODE);

  const applied = await withTransaction(ctx.getPool(), async (client) => {
    const result = await emailTokensRepo.checkCode(client, { userId: user.id, type: 'reset', code, consume: true });
    if (!result.ok) return false;
    await usersRepo.resetPassword(client, user.id, hashedPassword);
    await refreshTokensRepo.revokeAllForUser(client, user.id);
    return true;
  });
  if (!applied) return res.status(400).json(INVALID_CODE);

  res.json({ message: 'Mot de passe réinitialisé. Vous pouvez maintenant vous connecter.' });
}

module.exports = { checkCode, verifyEmail, confirmEmailChange, resendVerification, forgotPassword, resetPassword };
