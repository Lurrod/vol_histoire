'use strict';

// Comptes : inscription, connexion, sessions et codes par email. Ce fichier ne
// fait que déclarer les routes et leurs barrages ; chaque gestionnaire est une
// fonction nommée du même dossier, qui reçoit `ctx` ({ getPool, mailer }).

const express = require('express');
const asyncHandler = require('../../middleware/asyncHandler');
const verifyHcaptcha = require('../../middleware/hcaptcha');
const { authorize } = require('../../middleware/auth');
const { register } = require('./register');
const { login } = require('./login');
const { refresh, logout, logoutAll } = require('./sessions');
const {
  checkCode, verifyEmail, confirmEmailChange, resendVerification, forgotPassword, resetPassword,
} = require('./code-routes');

const passThrough = (req, res, next) => next();

module.exports = function createAuthRouter(getPool, {
  registerLimiter, loginLimiter, emailLimiter, refreshLimiter, codeLimiter, sessionsLimiter = passThrough,
  activationMailLimiter = passThrough, resetMailLimiter = passThrough, mailer,
}) {
  const router = express.Router();
  const ctx = { getPool, mailer };
  const run = (handler) => asyncHandler((req, res) => handler(ctx, req, res));
  const connected = authorize([1, 2, 3]);

  // Plafond par destinataire (SEC-001) : après le captcha, pour qu'un robot ne
  // consomme pas le quota d'une boîte sans l'avoir passé.
  router.post('/register', registerLimiter, verifyHcaptcha, activationMailLimiter, run(register));
  router.post('/login', loginLimiter, verifyHcaptcha, run(login));
  router.post('/refresh', refreshLimiter, run(refresh));
  router.post('/logout', run(logout));
  router.post('/auth/logout-all', sessionsLimiter, connected, run(logoutAll));

  router.post('/auth/check-code', codeLimiter, run(checkCode));
  router.post('/auth/verify-email', codeLimiter, run(verifyEmail));
  router.post('/auth/confirm-email-change', codeLimiter, connected, run(confirmEmailChange));
  router.post('/auth/resend-verification', emailLimiter, verifyHcaptcha, activationMailLimiter, run(resendVerification));
  router.post('/auth/forgot-password', emailLimiter, verifyHcaptcha, resetMailLimiter, run(forgotPassword));
  router.post('/auth/reset-password', codeLimiter, run(resetPassword));

  return router;
};
