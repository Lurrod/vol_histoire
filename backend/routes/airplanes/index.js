'use strict';

// Catalogue : liste, fiche, référentiels et édition. Ce fichier ne fait que
// déclarer les routes ; chaque gestionnaire est une fonction nommée du même
// dossier, qui reçoit `ctx` ({ getPool, getValidReferentials, onAirplaneChange }).

const express = require('express');
const { authorize } = require('../../middleware/auth');
const asyncHandler = require('../../middleware/asyncHandler');
const { idParam } = require('../../middleware/input-guards');
const { listAirplanes } = require('./list');
const sheet = require('./sheet');
const referentials = require('./referentials');
const { createAirplane, updateAirplane, deleteAirplane } = require('./edit');

module.exports = function createAirplanesRouter(getPool, { onAirplaneChange } = {}) {
  const router = express.Router();
  const filterValues = referentials.createFilterValues(getPool);
  const ctx = { getPool, onAirplaneChange, getValidReferentials: filterValues.get };
  const run = (handler) => asyncHandler((req, res) => handler(ctx, req, res));
  const editors = authorize([1, 2]);

  // Exposé pour les tests + invalidation manuelle si besoin
  router.invalidateReferentialCache = filterValues.invalidate;

  // Validation des IDs : entier int4 positif, sinon 400 avant toute requête
  // (« 2147483648 » faisait lever « integer out of range » → 500). SEC-003.
  router.param('id', idParam());

  router.get('/airplanes', run(listAirplanes));
  router.get('/airplanes/:id', run(sheet.getAirplane));
  router.get('/airplanes/:id/armament', run(sheet.getArmament));
  router.get('/airplanes/:id/tech', run(sheet.getTech));
  router.get('/airplanes/:id/missions', run(sheet.getMissions));
  router.get('/airplanes/:id/wars', run(sheet.getWars));
  router.get('/airplanes/:id/operators', run(sheet.getOperators));
  router.get('/airplanes/:id/related', run(sheet.getRelated));
  router.get('/airplanes/:id/lineage', run(sheet.getLineage));
  router.get('/airplanes/:id/favorite', authorize([1, 2, 3]), run(sheet.getFavorite));

  router.get('/countries', run(referentials.listCountries));
  router.get('/nations', run(referentials.listNations));
  router.get('/generations', run(referentials.listGenerations));
  router.get('/types', run(referentials.listTypes));
  router.get('/manufacturers', run(referentials.listManufacturers));
  router.get('/referentials', run(referentials.listReferentials));

  router.post('/airplanes', editors, run(createAirplane));
  router.put('/airplanes/:id', editors, run(updateAirplane));
  router.delete('/airplanes/:id', editors, run(deleteAirplane));

  return router;
};
