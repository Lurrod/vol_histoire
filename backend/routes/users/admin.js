'use strict';

const { isValidEmail, isValidName, isValidRoleId } = require('../../validators');
const { bumpTokenVersion } = require('../../middleware/auth');
const logger = require('../../logger');
const { withTransaction } = require('../../db');
const usersRepo = require('../../repositories/users');
const emailTokensRepo = require('../../repositories/email-tokens');
const refreshTokensRepo = require('../../repositories/refresh-tokens');
const { cleanSearch, parsePage } = require('../../middleware/input-guards');
const { LAST_ADMIN } = require('./last-admin');

const ADMIN = 1;
const ROLES = [ADMIN, 2, 3];

// -----------------------------------------------------------------------------
// Utilisateurs
// -----------------------------------------------------------------------------
async function listUsers(ctx, req, res) {
  const page = parsePage(req.query.page);
  if (page === null) {
    return res.status(400).json({ message: 'Paramètre page invalide' });
  }
  const limit = Math.min(100, Math.max(1, parseInt(req.query.limit, 10) || 20));
  const offset = (page - 1) * limit;
  const search = cleanSearch(req.query.search);

  // Filtre de rôle facultatif : absent ou vide = tous les rôles.
  const rawRole = req.query.role;
  if (rawRole !== undefined && rawRole !== '' && !isValidRoleId(rawRole)) {
    return res.status(400).json({ message: 'Rôle invalide (1 = admin, 2 = éditeur, 3 = membre)' });
  }
  const roleId = rawRole ? Number(rawRole) : null;

  // meta.roles : nombre de comptes par rôle pour la recherche courante,
  // filtre de rôle ignoré (compteurs des pastilles de filtre).
  const { total, roles, rows } = await usersRepo.findPage(ctx.getPool(), { search, roleId, limit, offset });
  res.json({
    data: rows,
    meta: { total, page, limit, totalPages: Math.ceil(total / limit), roles }
  });
}

/** Message du premier champ invalide d'une modification par un admin, ou null. */
function adminUpdateError({ name, email, role_id: roleId }) {
  if (!name || !isValidName(name)) return 'Nom invalide (2-255 caractères)';
  if (email !== undefined && !isValidEmail(email)) return 'Email invalide';
  if (roleId === undefined || !ROLES.includes(Number(roleId))) {
    return 'Rôle invalide (1 = admin, 2 = éditeur, 3 = membre)';
  }
  return null;
}

// PUT /admin/users/:id — nom et rôle obligatoires, email facultatif.
// Le rôle est toujours fourni : les sessions en cours sont donc toujours
// invalidées (révocation des refresh tokens + incrément de token_version),
// l'identité ou le périmètre d'autorisation pouvant avoir changé.
async function adminUpdateUser(ctx, req, res) {
  const { id } = req.params;
  const { name, email, role_id: roleId } = req.body;
  const invalid = adminUpdateError(req.body);
  if (invalid) return res.status(400).json({ message: invalid });

  const changes = {
    name: name.trim(),
    email: email !== undefined ? email.trim().toLowerCase() : undefined,
    roleId: Number(roleId),
  };

  try {
    const updated = await withTransaction(ctx.getPool(), async (client) => {
      if (changes.roleId !== ADMIN && await usersRepo.isLastAdmin(client, id)) return LAST_ADMIN;
      const row = await usersRepo.adminUpdate(client, id, changes);
      if (!row) return null;
      await refreshTokensRepo.revokeAllForUser(client, id);
      await bumpTokenVersion(client, id);
      // Nouvelle adresse : les codes envoyés à l'ancienne sont clos.
      if (changes.email !== undefined) await emailTokensRepo.closeAllOpen(client, id);
      return row;
    });

    if (updated === LAST_ADMIN) return res.status(409).json(LAST_ADMIN);
    if (!updated) {
      return res.status(404).json({ message: 'Utilisateur non trouvé' });
    }
    res.json(updated);
  } catch (error) {
    if (error.code === '23505') {
      return res.status(409).json({ message: 'Cet email est déjà utilisé' });
    }
    const entry = logger.error('Erreur admin mise à jour utilisateur', { error: error.message, route: `PUT /admin/users/${id}` });
    res.status(500).json({ error: 'Erreur serveur', errorId: entry.errorId });
  }
}

module.exports = { listUsers, adminUpdateUser };
