'use strict';

// Comptes utilisateurs : espace personnel et administration. Ce fichier ne
// fait que déclarer les routes et leurs barrages ; chaque gestionnaire est une
// fonction nommée du même dossier, qui reçoit `ctx` ({ getPool, mailer }).

const express = require('express');
const { authorize, isOwnerOrAdmin } = require('../../middleware/auth');
const asyncHandler = require('../../middleware/asyncHandler');
const { idParam } = require('../../middleware/input-guards');
const { exportMyData, getUser, updateUser, deleteUser } = require('./account');
const { listUsers, adminUpdateUser } = require('./admin');

const passThrough = (req, res, next) => next();

module.exports = function createUsersRouter(getPool, {
  mailer, dataExportLimiter = passThrough, currentPasswordLimiter = passThrough,
  emailChangeLimiter = passThrough, emailChangeMailLimiter = passThrough,
} = {}) {
  const router = express.Router();
  const ctx = { getPool, mailer };
  const run = (handler) => asyncHandler((req, res) => handler(ctx, req, res));
  const connected = authorize([1, 2, 3]);
  const admin = authorize([1]);

  // Validation des IDs : entier int4 positif, sinon 400 (SEC-003).
  router.param('id', idParam());

  router.get('/users', admin, run(listUsers));
  // Déclarée avant /users/:id par lisibilité (« me » n'est de toute façon pas
  // un identifiant valide).
  router.get('/users/me/export', dataExportLimiter, connected, run(exportMyData));
  router.get('/users/:id', connected, isOwnerOrAdmin('id'), run(getUser));
  router.put('/users/:id', connected, isOwnerOrAdmin('id'),
    currentPasswordLimiter, emailChangeLimiter, emailChangeMailLimiter, run(updateUser));
  router.put('/admin/users/:id', admin, run(adminUpdateUser));
  router.delete('/users/:id', connected, isOwnerOrAdmin('id'), currentPasswordLimiter, run(deleteUser));

  return router;
};
