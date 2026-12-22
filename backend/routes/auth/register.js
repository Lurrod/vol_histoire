'use strict';

const bcrypt = require('bcryptjs');
const crypto = require('crypto');
const { isValidEmail, isValidName } = require('../../validators');
const logger = require('../../logger');
const usersRepo = require('../../repositories/users');
const { VERIFY_CODE_TTL_MS, issueEmailCode } = require('./email-codes');

/** POST /api/register { name, email } */
async function register(ctx, req, res) {
  const { name } = req.body;
  const email = typeof req.body.email === 'string' ? req.body.email.trim().toLowerCase() : req.body.email;

  if (!name || !isValidName(name)) {
    return res.status(400).json({ message: 'Nom invalide (2-255 caractères)' });
  }
  if (!email || !isValidEmail(email)) {
    return res.status(400).json({ message: 'Email invalide' });
  }

  // Plus de mot de passe à l'inscription : le titulaire de la boîte le
  // choisit en saisissant son code (POST /auth/verify-email). Le compte
  // reçoit d'ici là un mot de passe aléatoire que personne ne connaît.
  const existing = await usersRepo.findRegistrationState(ctx.getPool(), email);
  const hashedPassword = await bcrypt.hash(crypto.randomBytes(32).toString('hex'), 12);

  // Anti-énumération : réponse identique, envoyée AVANT tout travail qui
  // dépend de l'existence du compte (transaction, envoi SMTP). Sinon le délai
  // de l'envoi trahirait les adresses non inscrites.
  res.status(201).json({ message: 'Compte créé. Un code d\'activation vient d\'être envoyé par email.' });

  try {
    // Adresse déjà inscrite et vérifiée : aucun compte ni jeton, mais le
    // titulaire est prévenu (avec son propre nom, pas celui du formulaire).
    if (existing && existing.email_verified) {
      await ctx.mailer.sendAccountExistsNotice(email, existing.name);
      return;
    }

    let userId;
    if (existing) {
      // Compte non vérifié déjà présent : on envoie simplement un nouveau
      // code (le précédent est remplacé).
      userId = existing.id;
      await usersRepo.renameUnverified(ctx.getPool(), userId, name);
    } else {
      userId = await usersRepo.insert(ctx.getPool(), { name, email, passwordHash: hashedPassword, roleId: 3 });
    }

    const verifyCode = await issueEmailCode(ctx, userId, 'verify', VERIFY_CODE_TTL_MS);
    try {
      await ctx.mailer.sendVerificationEmail(email, verifyCode);
    } catch (mailErr) {
      logger.warn('Premier envoi email échoué, retry...', { error: mailErr.message });
      await ctx.mailer.sendVerificationEmail(email, verifyCode);
    }
  } catch (err) {
    logger.error('Erreur inscription (après réponse)', { error: err.message, route: 'POST /register' });
  }
}

module.exports = { register };
