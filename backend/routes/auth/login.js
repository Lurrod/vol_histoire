'use strict';

const bcrypt = require('bcryptjs');
const { isValidEmail } = require('../../validators');
const { LOCKOUT_MAX_ATTEMPTS, LOCKOUT_DURATION_MIN } = require('../../utils/lockout');
const usersRepo = require('../../repositories/users');
const {
  generateAccessToken, generateRefreshToken, storeRefreshToken, setRefreshCookie,
} = require('../../middleware/auth');

// Lockout par compte — défense contre credential-stuffing distribué
// (rate-limit IP insuffisant si botnet). Constantes volontairement
// conservatrices : un user qui oublie son mdp a 10 essais avant blocage.

// Trois barrages : limiteur par IP (20 requêtes / 15 min, posé en premier
// pour compter aussi les envois sans jeton), hCaptcha invisible (bourrage
// d'identifiants automatisé, réparti sur de nombreuses IP), puis verrou par
// compte (LOCKOUT_MAX_ATTEMPTS échecs → LOCKOUT_DURATION_MIN minutes).
async function login(ctx, req, res) {
  const { password } = req.body;
  const email = typeof req.body.email === 'string' ? req.body.email.trim().toLowerCase() : req.body.email;

  if (!email || !isValidEmail(email)) {
    return res.status(400).json({ message: 'Email invalide' });
  }
  if (!password || typeof password !== 'string') {
    return res.status(400).json({ message: 'Mot de passe requis' });
  }

  const userData = await usersRepo.findForLogin(ctx.getPool(), email);

  // Verrou par compte : l'essai est compté AVANT bcrypt, en une requête
  // atomique qui refuse si le compte est verrouillé à cet instant (voir
  // usersRepo.reserveLoginAttempt). Compter après coup laissait une rafale
  // de tentatives concurrentes être évaluée bien au-delà du plafond.
  const reserved = userData
    ? await usersRepo.reserveLoginAttempt(ctx.getPool(), userData.id, {
      maxAttempts: LOCKOUT_MAX_ATTEMPTS, lockMinutes: LOCKOUT_DURATION_MIN,
    })
    : false;

  // Anti timing-attack : bcrypt.compare est toujours exécuté, même si
  // l'utilisateur n'existe pas ou que le compte est verrouillé, pour
  // garantir un temps de réponse constant. Le résultat d'un essai non
  // réservé est ignoré.
  const DUMMY_HASH = '$2a$12$mPEeg.GN9eKdtN4Hd23tve9R3aTnsNjlXIz9.tO5hM2ZU1EPP3BvC';
  const storedHash = userData ? userData.password : DUMMY_HASH;
  const validPassword = await bcrypt.compare(password, storedHash);

  // Compte inconnu, verrouillé, mot de passe faux ou compte NON ACTIVÉ :
  // même 400 générique (pas d'énumération des comptes). Un 403
  // EMAIL_NOT_VERIFIED, même réservé au bon mot de passe, était un oracle
  // combiné à l'inscription : s'inscrire sur une adresse avec P puis se
  // connecter avec P répondait 403 si l'adresse était libre (le compte venait
  // d'être créé avec P), 400 si elle existait déjà. Le mot de passe actif se
  // choisit de toute façon à l'activation (/auth/verify-email). L'échec est
  // déjà compté par la réserve.
  if (!reserved || !validPassword || !userData.email_verified) {
    return res.status(400).json({ message: 'Email ou mot de passe incorrect' });
  }

  // Login réussi : l'essai réservé n'était pas un échec, compteur remis à zéro.
  await usersRepo.resetFailedLogins(ctx.getPool(), userData.id);

  const accessToken = generateAccessToken(userData);
  // « Se souvenir de moi » (CONT-002) : absent = persistant (clients de l'API).
  const persistent = req.body.remember !== false;
  const { token: refreshToken, jti } = generateRefreshToken(userData, { persistent });

  // Stocker le refresh token en base pour pouvoir le révoquer
  await storeRefreshToken(jti, userData.id);

  setRefreshCookie(res, refreshToken, { persistent });

  res.json({ message: 'Connexion réussie', token: accessToken });
}

module.exports = { login };
