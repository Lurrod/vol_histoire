'use strict';

const jwt = require('jsonwebtoken');
const logger = require('../../logger');
const { withTransaction } = require('../../db');
const usersRepo = require('../../repositories/users');
const refreshTokensRepo = require('../../repositories/refresh-tokens');
const {
  generateAccessToken, generateRefreshToken, getRefreshTokenState, revokeRefreshToken, rotateRefreshToken,
  setRefreshCookie, isPersistentRefresh, clearRefreshCookie, REFRESH_COOKIE_NAME, JWT_VERIFY_OPTIONS,
} = require('../../middleware/auth');

/**
 * Révocation de toutes les sessions après un rejeu de refresh token.
 * C'est le moment précis où une compromission est suspectée : un échec ne
 * peut pas passer en silence. Une seconde tentative absorbe un incident
 * passager (connexion perdue, timeout) ; si elle échoue aussi, l'échec est
 * journalisé en erreur (donc remonté à Sentry) avec l'utilisateur concerné.
 * La réponse au client reste 401 REFRESH_REPLAY : son cookie est effacé dans
 * tous les cas, et un code distinct n'apprendrait rien d'utile à un attaquant.
 *
 * Comme « Se déconnecter de tous les appareils » (SEC-002) : révoquer les
 * refresh tokens ne suffit pas, l'access token obtenu par le voleur lors de
 * sa rotation resterait valide jusqu'à expiration. L'incrément de
 * token_version, dans la même transaction, le fait refuser par authorize().
 */
function revokeAllSessions(ctx, userId) {
  return withTransaction(ctx.getPool(), async (client) => {
    await refreshTokensRepo.revokeAllForUser(client, userId);
    await usersRepo.bumpTokenVersion(client, userId);
  });
}

async function revokeAllAfterReplay(ctx, userId, jti) {
  try {
    await revokeAllSessions(ctx, userId);
  } catch {
    try {
      await revokeAllSessions(ctx, userId);
    } catch (err) {
      logger.error('Échec de la révocation des sessions après rejeu de refresh token', {
        error: err, userId, jti, route: 'POST /refresh',
      });
    }
  }
}

// POST /api/refresh — try/catch manuel : logique métier dans le catch.
async function refresh(ctx, req, res) {
  const refreshToken = req.cookies[REFRESH_COOKIE_NAME];
  if (!refreshToken) {
    return res.status(401).json({ message: 'Aucun refresh token', code: 'NO_REFRESH_TOKEN' });
  }

  try {
    const decoded = jwt.verify(refreshToken, process.env.REFRESH_SECRET, JWT_VERIFY_OPTIONS);

    const tokenState = decoded.jti ? await getRefreshTokenState(decoded.jti) : { state: 'unknown' };

    // Un jeton déjà remplacé par rotation qui revient : quelqu'un d'autre a
    // rafraîchi avec, ou rafraîchit encore. On ne peut pas savoir lequel des
    // deux est légitime : on coupe toute la session de l'utilisateur.
    if (tokenState.state === 'reused') {
      logger.warn('Replay refresh token détecté — révocation totale', {
        userId: tokenState.userId, jti: decoded.jti, route: 'POST /refresh',
      });
      await revokeAllAfterReplay(ctx, tokenState.userId, decoded.jti);
      clearRefreshCookie(res);
      return res.status(401).json({ message: 'Session compromise', code: 'REFRESH_REPLAY' });
    }
    if (tokenState.state !== 'valid') {
      clearRefreshCookie(res);
      return res.status(401).json({ message: 'Refresh token révoqué ou invalide', code: 'REFRESH_REVOKED' });
    }

    // Récupérer les données fraîches de l'utilisateur en DB
    const user = await usersRepo.findSessionUser(ctx.getPool(), decoded.id);
    if (!user) {
      clearRefreshCookie(res);
      await revokeRefreshToken(decoded.jti);
      return res.status(401).json({ message: 'Utilisateur introuvable', code: 'USER_NOT_FOUND' });
    }

    // Rotation atomique (BEGIN/COMMIT) : révocation ancienne + insertion
    // nouvelle dans la même transaction. Protège contre :
    //   - Crash entre les 2 étapes (session orpheline ou double-active)
    //   - Race condition 2 requêtes concurrentes de /refresh avec le même JTI
    const newAccessToken = generateAccessToken(user);
    // La rotation garde le choix fait à la connexion (cookies de session ou non).
    const persistent = isPersistentRefresh(decoded);
    const { token: newRefreshToken, jti: newJti } = generateRefreshToken(user, { persistent });

    try {
      await rotateRefreshToken(decoded.jti, newJti, user.id, user.token_version);
    } catch (rotationError) {
      // Sessions révoquées pendant la rotation (changement de mot de passe,
      // déconnexion partout…) : refus simple, l'ancien jeton est déjà révoqué.
      if (rotationError.code === 'REFRESH_STALE') {
        clearRefreshCookie(res);
        return res.status(401).json({ message: 'Refresh token révoqué ou invalide', code: 'REFRESH_REVOKED' });
      }
      // Replay détecté : un attaquant tente de réutiliser un ancien token.
      // Défense en profondeur : on révoque TOUTES les sessions de l'user.
      if (rotationError.code === 'REFRESH_REPLAY') {
        logger.warn('Replay refresh token détecté — révocation totale', {
          userId: user.id, jti: decoded.jti, route: 'POST /refresh',
        });
        await revokeAllAfterReplay(ctx, user.id, decoded.jti);
        clearRefreshCookie(res);
        return res.status(401).json({ message: 'Session compromise', code: 'REFRESH_REPLAY' });
      }
      throw rotationError;
    }

    setRefreshCookie(res, newRefreshToken, { persistent });
    res.json({ token: newAccessToken });
  } catch (error) {
    logger.warn('Refresh token invalide', { error: error.message, route: 'POST /refresh' });
    clearRefreshCookie(res);
    return res.status(401).json({ message: 'Refresh token invalide', code: 'REFRESH_INVALID' });
  }
}

async function logout(ctx, req, res) {
  // S2 FIX : Révoquer le refresh token en base lors de la déconnexion
  const refreshToken = req.cookies[REFRESH_COOKIE_NAME];
  if (refreshToken) {
    try {
      const decoded = jwt.verify(refreshToken, process.env.REFRESH_SECRET, JWT_VERIFY_OPTIONS);
      if (decoded.jti) {
        await revokeRefreshToken(decoded.jti);
      }
    } catch (err) {
      logger.warn('Logout avec token invalide/expiré', { error: err.message, route: 'POST /logout' });
    }
  }
  clearRefreshCookie(res);
  res.json({ message: 'Déconnexion réussie' });
}

// POST /api/auth/logout-all — « Se déconnecter de tous les appareils ».
// Dans une transaction : révocation de tous les refresh tokens du compte et
// incrément de token_version, qui fait refuser par authorize() tout access
// token déjà émis, y compris celui de cette requête. Le cookie de ce
// navigateur est effacé : il faut se reconnecter partout.
async function logoutAll(ctx, req, res) {
  const userId = Number(req.user.id);
  await withTransaction(ctx.getPool(), async (client) => {
    await refreshTokensRepo.revokeAllForUser(client, userId);
    await usersRepo.bumpTokenVersion(client, userId);
  });
  logger.info('Déconnexion de tous les appareils', { userId, route: 'POST /auth/logout-all' });
  clearRefreshCookie(res);
  res.json({ message: 'Toutes les sessions ont été fermées' });
}

module.exports = { refresh, logout, logoutAll };
