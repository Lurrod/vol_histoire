'use strict';

const { validateAirplaneData } = require('../../validators');
const airplanesRepo = require('../../repositories/airplanes');

// Vérifie l'existence des clés étrangères d'un avion en une seule requête.
// Retourne un tableau de messages d'erreur (vide si tout est valide).
async function validateAirplaneFKs(pool, body) {
  const { country_ok, manufacturer_ok, generation_ok, type_ok } = await airplanesRepo.checkForeignKeys(pool, body);
  const errors = [];
  if (!country_ok)      errors.push('country_id invalide');
  if (!manufacturer_ok) errors.push('id_manufacturer invalide');
  if (!generation_ok)   errors.push('id_generation invalide');
  if (!type_ok)         errors.push('type invalide');
  return errors;
}

// Création et modification : les colonnes écrites sont celles de
// utils/airplane-fields.js (source unique), dans le même ordre.
async function createAirplane(ctx, req, res) {
  const errors = validateAirplaneData(req.body);
  if (errors.length > 0) {
    return res.status(400).json({ message: 'Données invalides', errors });
  }

  const fkErrors = await validateAirplaneFKs(ctx.getPool(), req.body);
  if (fkErrors.length > 0) {
    return res.status(400).json({ message: 'Référence invalide', errors: fkErrors });
  }

  const created = await airplanesRepo.insert(ctx.getPool(), req.body);
  ctx.onAirplaneChange?.();
  res.status(201).json(created);
}

async function updateAirplane(ctx, req, res) {
  const { id } = req.params;

  const errors = validateAirplaneData(req.body);
  if (errors.length > 0) {
    return res.status(400).json({ message: 'Données invalides', errors });
  }

  const fkErrors = await validateAirplaneFKs(ctx.getPool(), req.body);
  if (fkErrors.length > 0) {
    return res.status(400).json({ message: 'Référence invalide', errors: fkErrors });
  }

  // Sanity : un avion ne peut pas se référencer lui-même comme predecessor/successor/rival
  const { predecessor_id, successor_id, rival_id } = req.body;
  const selfRefIds = [predecessor_id, successor_id, rival_id]
    .map(v => v == null || v === '' ? null : Number(v))
    .filter(v => v != null && v === Number(id));
  if (selfRefIds.length > 0) {
    return res.status(400).json({ message: "Un avion ne peut pas se référencer lui-même (prédécesseur / successeur / rival)." });
  }

  const updated = await airplanesRepo.update(ctx.getPool(), id, req.body);
  if (!updated) {
    return res.status(404).json({ message: 'Avion non trouvé' });
  }

  ctx.onAirplaneChange?.();
  res.json(updated);
}

async function deleteAirplane(ctx, req, res) {
  const removed = await airplanesRepo.remove(ctx.getPool(), req.params.id);
  if (!removed) {
    return res.status(404).json({ message: 'Avion non trouvé' });
  }
  ctx.onAirplaneChange?.();
  res.json({ message: `Avion "${removed.name}" supprimé avec succès` });
}

module.exports = { createAirplane, updateAirplane, deleteAirplane };
