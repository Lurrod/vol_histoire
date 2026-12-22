'use strict';

/**
 * Réponse 409 quand une rétrogradation ou une suppression laisserait le site
 * sans administrateur (SEC-002) : plus personne ne pourrait l'administrer sans
 * passer par la base. Le contrôle se fait dans la transaction
 * (repositories/users.js#isLastAdmin).
 */
const LAST_ADMIN = Object.freeze({
  message: 'Action impossible : ce compte est le dernier administrateur. Nommez d\'abord un autre administrateur.',
  code: 'LAST_ADMIN',
});

module.exports = { LAST_ADMIN };
