'use strict';

const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const { isValidEmail, isValidName, isValidPassword } = require('../../validators');
const {
  bumpTokenVersion, generateAccessToken, generateRefreshToken, storeRefreshToken,
  setRefreshCookie, isPersistentRefresh, REFRESH_COOKIE_NAME,
} = require('../../middleware/auth');
const logger = require('../../logger');
const { withTransaction } = require('../../db');
const usersRepo = require('../../repositories/users');
const emailTokensRepo = require('../../repositories/email-tokens');
const refreshTokensRepo = require('../../repositories/refresh-tokens');
const favoritesRepo = require('../../repositories/favorites');
const { LOCKOUT_MAX_ATTEMPTS, LOCKOUT_DURATION_MIN } = require('../../utils/lockout');
const { LAST_ADMIN } = require('./last-admin');

// Durée de validité du code de confirmation d'un changement d'adresse
const EMAIL_CHANGE_TTL_MS = 30 * 60 * 1000;
const EMAIL_CHANGE_SENT = 'Un code de confirmation a été envoyé à la nouvelle adresse. '
  + 'Elle remplacera l\'actuelle une fois le code saisi.';

/**
 * Confirmation d'une action sensible par le mot de passe actuel (SEC-005).
 * Un échec compte comme un échec de connexion (même verrouillage) ; un
 * compte verrouillé est refusé sans comparaison. Renvoie la réponse
 * d'erreur à envoyer, ou null si le mot de passe est confirmé.
 */
async function checkCurrentPassword(ctx, user, currentPassword) {
  if (typeof currentPassword !== 'string' || !currentPassword) {
    return { status: 400, body: { message: 'Mot de passe actuel requis', code: 'CURRENT_PASSWORD_REQUIRED' } };
  }
  const invalid = { status: 403, body: { message: 'Mot de passe actuel incorrect', code: 'CURRENT_PASSWORD_INVALID' } };
  // Essai compté avant bcrypt, refusé si le compte est verrouillé (même
  // verrou que la connexion, voir usersRepo.reserveLoginAttempt).
  const reserved = await usersRepo.reserveLoginAttempt(ctx.getPool(), user.id, {
    maxAttempts: LOCKOUT_MAX_ATTEMPTS, lockMinutes: LOCKOUT_DURATION_MIN,
  });
  if (!reserved) return invalid;
  if (await bcrypt.compare(currentPassword, user.password)) {
    await usersRepo.resetFailedLogins(ctx.getPool(), user.id);
    return null;
  }
  return invalid;
}

// Export des données personnelles du compte connecté (droit d'accès et à la
// portabilité, LEGAL-011) : profil et favoris, en JSON téléchargeable.
// Le choix de cookies n'est conservé que dans le navigateur : `consent` vaut
// null côté serveur. Déclarée avant /users/:id par lisibilité (« me » n'est
// de toute façon pas un identifiant valide).
async function exportMyData(ctx, req, res) {
  const userId = Number(req.user.id);
  const [user, favorites] = await Promise.all([
    usersRepo.findForExport(ctx.getPool(), userId),
    favoritesRepo.listForExport(ctx.getPool(), userId),
  ]);
  if (!user) {
    return res.status(404).json({ message: 'Utilisateur non trouvé' });
  }
  const payload = {
    exported_at: new Date().toISOString(),
    user,
    favorites,
    consent: null,
  };
  res.set('Cache-Control', 'no-store');
  res.set('Content-Disposition', `attachment; filename="vol-histoire-donnees-${userId}.json"`);
  res.type('application/json; charset=utf-8').send(JSON.stringify(payload, null, 2));
}

async function getUser(ctx, req, res) {
  const user = await usersRepo.findPublicById(ctx.getPool(), req.params.id);
  if (!user) {
    return res.status(404).json({ message: 'Utilisateur non trouvé' });
  }
  res.json(user);
}

/**
 * Prépare un changement d'adresse : code 'email' porteur de la nouvelle
 * adresse, envoyé à celle-ci (il se saisit dans les réglages, voir
 * POST /auth/confirm-email-change), avertissement envoyé à l'ancienne.
 * Les échecs d'envoi sont journalisés sans changer la réponse.
 */
async function requestEmailChange(ctx, user, newEmail) {
  const code = emailTokensRepo.generateCode();
  const expiresAt = new Date(Date.now() + EMAIL_CHANGE_TTL_MS);
  await withTransaction(ctx.getPool(), (client) =>
    emailTokensRepo.replaceOpen(client, { userId: user.id, type: 'email', code, expiresAt, newEmail })
  );
  try {
    await ctx.mailer.sendEmailChangeConfirmation(newEmail, user.name, code);
    await ctx.mailer.sendEmailChangeNotice(user.email, user.name);
  } catch (err) {
    logger.error('Erreur envoi emails de changement d\'adresse', { error: err.message, userId: user.id });
  }
}

/** Message du premier champ invalide d'un changement de profil, ou null. */
function profileError({ name, email, password }) {
  if (name !== undefined && !isValidName(name)) return 'Nom invalide (2-255 caractères)';
  if (email !== undefined && !isValidEmail(email)) return 'Email invalide';
  if (password !== undefined && !isValidPassword(password)) {
    return 'Mot de passe invalide (8-128 caractères, 1 majuscule, 1 minuscule, 1 chiffre)';
  }
  return null;
}

/** Nouvelle adresse normalisée, ou null si elle est absente ou inchangée. */
function changedEmail(email, current) {
  const next = email ? email.trim().toLowerCase() : '';
  return next && next !== current ? next : null;
}

/**
 * Écrit le profil dans une transaction. Un nouveau mot de passe, ou une
 * adresse changée par un admin (`directEmail`), coupe toutes les sessions.
 */
function saveProfile(ctx, user, { name, directEmail, passwordHash }) {
  return withTransaction(ctx.getPool(), async (client) => {
    let row = { id: user.id, name: user.name, email: user.email };
    if (name || directEmail || passwordHash) {
      row = await usersRepo.updateProfile(client, user.id, {
        name: name || undefined, email: directEmail || undefined, passwordHash: passwordHash || undefined,
      });
    }
    if (passwordHash || directEmail) {
      await refreshTokensRepo.revokeAllForUser(client, user.id);
      row = { ...row, token_version: await bumpTokenVersion(client, user.id) };
    }
    // Adresse changée par un admin : les codes envoyés à l'ancienne
    // adresse ne doivent plus ouvrir le compte.
    if (directEmail) await emailTokensRepo.closeAllOpen(client, user.id);
    return row;
  });
}

/**
 * Rouvre une session après le changement de son propre mot de passe : toutes
 * viennent d'être coupées, y compris celle de cette requête.
 * @returns {Promise<string>} le nouvel access token
 */
async function reopenSession(req, res, updated) {
  const fresh = { ...updated, role_id: updated.role_id ?? req.user.role };
  // Même durée de session qu'avant (« Se souvenir de moi », CONT-002) : lue
  // dans le jeton de cet onglet, qui vient d'être révoqué.
  const current = req.cookies && req.cookies[REFRESH_COOKIE_NAME];
  const persistent = isPersistentRefresh(current ? jwt.decode(current) : null);
  const { token: refreshToken, jti } = generateRefreshToken(fresh, { persistent });
  await storeRefreshToken(jti, fresh.id);
  setRefreshCookie(res, refreshToken, { persistent });
  return generateAccessToken(fresh);
}

// Changement de profil. Pour son propre compte, l'email et le mot de passe
// exigent le mot de passe actuel : un access token volé (XSS, poste resté
// ouvert) ne doit pas suffire à s'approprier durablement le compte.
// Le nouvel email n'est appliqué qu'après saisie du code envoyé à cette
// adresse (POST /auth/confirm-email-change) ; la réponse est identique que
// l'adresse soit libre ou déjà prise, pour ne pas révéler les comptes existants.
async function updateUser(ctx, req, res) {
  const { id } = req.params;
  const { name, email, password, currentPassword } = req.body;
  const invalid = profileError(req.body);
  if (invalid) return res.status(400).json({ message: invalid });

  const user = await usersRepo.findWithPassword(ctx.getPool(), id);
  if (!user) {
    return res.status(404).json({ message: 'Utilisateur non trouvé' });
  }
  const isSelf = Number(req.user.id) === Number(id);
  // Adresse absente ou identique à l'actuelle : null, rien à changer.
  const newEmail = changedEmail(email, user.email);
  const emailChanges = newEmail !== null;

  if (!name && !emailChanges && !password) {
    return res.status(400).json({ message: 'Aucune donnée à mettre à jour' });
  }

  if (isSelf && (emailChanges || password)) {
    const refusal = await checkCurrentPassword(ctx, user, currentPassword);
    if (refusal) return res.status(refusal.status).json(refusal.body);
  }

  const passwordHash = password ? await bcrypt.hash(password, 12) : null;
  // Un admin agissant sur le compte d'un autre applique l'email directement.
  const directEmail = emailChanges && !isSelf ? newEmail : null;

  let updated;
  try {
    updated = await saveProfile(ctx, user, { name, directEmail, passwordHash });
  } catch (error) {
    if (error.code !== '23505') throw error;
    return res.status(409).json({ message: 'Cet email est déjà utilisé' });
  }

  const emailChangePending = emailChanges && isSelf;
  if (emailChangePending) await requestEmailChange(ctx, user, newEmail);

  const body = {
    message: emailChangePending ? EMAIL_CHANGE_SENT : 'Mise à jour réussie',
    user: { id: updated.id, name: updated.name, email: updated.email, role_id: updated.role_id },
    emailChangePending,
  };
  if (isSelf && passwordHash) body.token = await reopenSession(req, res, updated);
  res.json(body);
}

// Suppression définitive. Sur son propre compte, le mot de passe actuel est
// exigé comme pour l'adresse et le mot de passe (SEC-005) : un access token
// volé ne doit pas suffire à effacer un compte. Un administrateur qui
// supprime le compte d'un autre n'a pas à le connaître.
async function deleteUser(ctx, req, res) {
  const { id } = req.params;
  if (Number(req.user.id) === Number(id)) {
    const user = await usersRepo.findWithPassword(ctx.getPool(), id);
    if (!user) return res.status(404).json({ message: 'Utilisateur non trouvé' });
    const refusal = await checkCurrentPassword(ctx, user, req.body.currentPassword);
    if (refusal) return res.status(refusal.status).json(refusal.body);
  }

  // Transaction : révoquer les sessions + supprimer le compte
  const deleted = await withTransaction(ctx.getPool(), async (client) => {
    if (await usersRepo.isLastAdmin(client, id)) return LAST_ADMIN;
    await refreshTokensRepo.revokeAllForUser(client, id);
    return usersRepo.deleteById(client, id);
  });
  if (deleted === LAST_ADMIN) return res.status(409).json(LAST_ADMIN);
  if (!deleted) {
    return res.status(404).json({ message: 'Utilisateur non trouvé' });
  }
  res.json({ message: 'Compte supprimé avec succès' });
}

module.exports = { exportMyData, getUser, updateUser, deleteUser };
