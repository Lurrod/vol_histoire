'use strict';

// -----------------------------------------------------------------------------
// Accès aux données — comptes utilisateurs (table users).
//
// Les fonctions qui écrivent dans le cadre d'une opération à plusieurs étapes
// (vérification, réinitialisation, changement d'adresse…) reçoivent le client
// de la transaction ouverte par l'appelant (db.js#withTransaction).
// -----------------------------------------------------------------------------

// --- Lecture ------------------------------------------------------------------

/** Ligne utile à la connexion (hash, verrouillage, version de jeton). */
async function findForLogin(db, email) {
  const result = await db.query(
    'SELECT id, name, email, password, role_id, token_version, email_verified, failed_login_count, locked_until FROM users WHERE email = $1',
    [email]
  );
  return result.rows[0] || null;
}

/** @returns {Promise<{ id: number, email_verified: boolean }|null>} */
async function findRegistrationState(db, email) {
  // name : celui du TITULAIRE, pour l'avertissement d'inscription en double —
  // jamais celui saisi dans le formulaire, choisi par n'importe qui.
  const result = await db.query('SELECT id, name, email_verified FROM users WHERE email = $1', [email]);
  return result.rows[0] || null;
}

/** Destinataire d'un email transactionnel. @returns {Promise<{ id, name, email_verified }|null>} */
async function findMailRecipient(db, email) {
  const result = await db.query(
    'SELECT id, name, email_verified FROM users WHERE email = $1',
    [email]
  );
  return result.rows[0] || null;
}

/** Données d'un nouveau jeton de session. */
async function findSessionUser(db, id) {
  const result = await db.query(
    'SELECT id, name, email, role_id, token_version FROM users WHERE id = $1',
    [id]
  );
  return result.rows[0] || null;
}

async function findContact(db, id) {
  const result = await db.query('SELECT name, email FROM users WHERE id = $1', [id]);
  return result.rows[0] || null;
}

/**
 * Profil public (sans hash ni token_version), avec la date d'inscription
 * (« membre depuis » des réglages).
 */
async function findPublicById(db, id) {
  const result = await db.query('SELECT id, name, email, role_id, created_at FROM users WHERE id = $1', [id]);
  return result.rows[0] || null;
}

/**
 * Données personnelles du compte pour l'export (LEGAL-011) : toutes les
 * colonnes de `users` sauf le hash du mot de passe et `token_version`
 * (mécanique interne de révocation), avec le nom du rôle.
 */
async function findForExport(db, id) {
  const result = await db.query(
    `SELECT u.id, u.name, u.email, r.name AS role, u.email_verified,
            u.created_at, u.updated_at, u.failed_login_count, u.locked_until
     FROM users u
     LEFT JOIN roles r ON r.id = u.role_id
     WHERE u.id = $1`,
    [id]
  );
  return result.rows[0] || null;
}

/** Profil avec hash, pour vérifier le mot de passe actuel. */
async function findWithPassword(db, id) {
  const result = await db.query('SELECT id, name, email, password, failed_login_count, locked_until FROM users WHERE id = $1', [id]);
  return result.rows[0] || null;
}

/** Rôle et version de jeton, relus par authorize() à chaque requête. */
async function findAuthState(db, id) {
  const result = await db.query('SELECT role_id, token_version FROM users WHERE id = $1', [id]);
  return result.rows[0] || null;
}

/** Rôles connus (1 = admin, 2 = éditeur, 3 = membre), clés de `roles` dans findPage. */
const ROLE_IDS = [1, 2, 3];

/**
 * Page de la liste d'administration, recherche ILIKE sur nom et email,
 * filtre facultatif sur le rôle.
 *
 * Un seul comptage groupé par rôle, sur la recherche SEULE (sans le filtre de
 * rôle) : il donne à la fois les compteurs des pastilles de filtre (`roles`,
 * toujours les trois clés) et le total de la page demandée — celui du rôle
 * filtré, ou la somme de tous les groupes (comptes sans rôle compris).
 *
 * @param {{ search?: string, roleId?: number|null, limit: number, offset: number }} options
 * @returns {Promise<{ total: number, roles: { 1: number, 2: number, 3: number }, rows: object[] }>}
 */
async function findPage(db, { search, roleId = null, limit, offset }) {
  const whereParts = [];
  const whereValues = [];
  if (search) {
    whereValues.push(`%${search}%`);
    whereParts.push(`(name ILIKE $${whereValues.length} OR email ILIKE $${whereValues.length})`);
  }
  const whereSql = whereParts.length ? `WHERE ${whereParts.join(' AND ')}` : '';

  const countResult = await db.query(
    `SELECT role_id, COUNT(*) AS count FROM users ${whereSql} GROUP BY role_id`,
    whereValues
  );
  const roles = Object.fromEntries(ROLE_IDS.map((id) => [id, 0]));
  let all = 0;
  for (const row of countResult.rows) {
    const count = parseInt(row.count, 10) || 0;
    all += count;
    const id = Number(row.role_id);
    if (ROLE_IDS.includes(id)) roles[id] = count;
  }
  const total = roleId ? roles[roleId] : all;

  const listParts = [...whereParts];
  const listValues = [...whereValues];
  if (roleId) {
    listValues.push(roleId);
    listParts.push(`role_id = $${listValues.length}`);
  }
  const listWhere = listParts.length ? `WHERE ${listParts.join(' AND ')}` : '';
  const pageValues = [...listValues, limit, offset];
  const result = await db.query(
    `SELECT id, name, email, role_id FROM users ${listWhere} ORDER BY id LIMIT $${pageValues.length - 1} OFFSET $${pageValues.length}`,
    pageValues
  );
  return { total, roles, rows: result.rows };
}

// --- Inscription et connexion -------------------------------------------------

/** @returns {Promise<number>} id du compte créé */
async function insert(db, { name, email, passwordHash, roleId }) {
  const result = await db.query(
    'INSERT INTO users (name, email, password, role_id) VALUES ($1, $2, $3, $4) RETURNING id',
    [name, email, passwordHash, roleId]
  );
  return result.rows[0].id;
}

/** Renomme un compte tant qu'il n'est pas vérifié (nouvelle inscription). */
async function renameUnverified(db, id, name) {
  await db.query('UPDATE users SET name = $1 WHERE id = $2 AND email_verified = FALSE', [name, id]);
}

/**
 * Réserve un essai de mot de passe AVANT la comparaison bcrypt, en une seule
 * requête atomique : le compteur d'essais est incrémenté en SQL et la réserve
 * n'est accordée que si le compte n'est pas verrouillé à cet instant. Au
 * seuil, le compte se verrouille `lockMinutes` minutes. Une réussite remet
 * ensuite le compteur à zéro (resetFailedLogins).
 *
 * Compter avant bcrypt, et non après, borne le nombre de mots de passe
 * évalués même sous concurrence : avec un comptage après coup, des tentatives
 * lancées en rafale lisaient toutes un compte libre et étaient toutes
 * évaluées (bcrypt dure ~300 ms), bien au-delà du plafond.
 *
 * Un verrou expiré remet le décompte à zéro (SEC-006) : cet essai compte
 * pour 1. Sans cela, le compteur restait au seuil et un seul échec
 * reverrouillait le compte 15 minutes ; un tiers connaissant l'adresse
 * pouvait le maintenir bloqué avec une tentative par quart d'heure.
 * @returns {Promise<boolean>} false si le compte est verrouillé (ou absent) : ne pas comparer
 */
async function reserveLoginAttempt(db, id, { maxAttempts, lockMinutes }) {
  const result = await db.query(
    `UPDATE users
           SET failed_login_count = CASE
                 WHEN locked_until <= NOW() THEN 1
                 ELSE failed_login_count + 1
               END,
               locked_until = CASE
                 WHEN (CASE WHEN locked_until <= NOW() THEN 1 ELSE failed_login_count + 1 END) >= $1
                   THEN NOW() + ($2 || ' minutes')::interval
               END
           WHERE id = $3 AND (locked_until IS NULL OR locked_until <= NOW())
           RETURNING id`,
    [maxAttempts, String(lockMinutes), id]
  );
  return result.rowCount === 1;
}

/** Mot de passe vérifié : l'essai réservé n'est pas un échec, compteur remis à zéro. */
async function resetFailedLogins(db, id) {
  await db.query(
    'UPDATE users SET failed_login_count = 0, locked_until = NULL WHERE id = $1',
    [id]
  );
}

// --- Écritures liées aux jetons email ----------------------------------------

/** Vérification : mot de passe choisi par le titulaire de la boîte, compte activé. */
async function activateWithPassword(db, id, passwordHash) {
  await db.query(
    `UPDATE users
         SET password = $1, email_verified = TRUE, failed_login_count = 0, locked_until = NULL,
             token_version = token_version + 1
         WHERE id = $2`,
    [passwordHash, id]
  );
}

/** Changement d'adresse confirmé (lève 23505 si l'adresse a été prise entre-temps). */
async function applyEmailChange(db, id, email) {
  await db.query(
    'UPDATE users SET email = $1, email_verified = TRUE, token_version = token_version + 1 WHERE id = $2',
    [email, id]
  );
}

async function resetPassword(db, id, passwordHash) {
  await db.query(
    'UPDATE users SET password = $1, failed_login_count = 0, locked_until = NULL, token_version = token_version + 1 WHERE id = $2',
    [passwordHash, id]
  );
}

// --- Profil et administration -------------------------------------------------

/**
 * UPDATE des seules colonnes fournies, dans l'ordre (name, email, password).
 * @param {{ name?: string, email?: string, passwordHash?: string }} changes
 * @returns {Promise<object|null>} { id, name, email, role_id, token_version }, null si rien à écrire
 */
async function updateProfile(db, id, { name, email, passwordHash }) {
  const fields = [];
  const values = [];
  if (name) { values.push(name); fields.push(`name = $${values.length}`); }
  if (email) { values.push(email); fields.push(`email = $${values.length}`); }
  if (passwordHash) { values.push(passwordHash); fields.push(`password = $${values.length}`); }
  if (fields.length === 0) return null;
  values.push(id);
  const result = await db.query(
    `UPDATE users SET ${fields.join(', ')} WHERE id = $${values.length} RETURNING id, name, email, role_id, token_version`,
    values
  );
  return result.rows[0];
}

/**
 * UPDATE d'administration (nom, email, rôle) ; les valeurs undefined sont ignorées.
 * @returns {Promise<object|null>} { id, name, email, role_id }, null si l'id n'existe pas
 */
async function adminUpdate(db, id, { name, email, roleId }) {
  const fields = [];
  const values = [];
  let i = 1;
  if (name !== undefined) { fields.push(`name = $${i++}`); values.push(name); }
  if (email !== undefined) { fields.push(`email = $${i++}`); values.push(email); }
  if (roleId !== undefined) { fields.push(`role_id = $${i++}`); values.push(roleId); }
  values.push(id);
  const result = await db.query(
    `UPDATE users SET ${fields.join(', ')} WHERE id = $${i} RETURNING id, name, email, role_id`,
    values
  );
  return result.rows[0] || null;
}

/**
 * true si `id` est le seul administrateur capable de se connecter (adresse
 * vérifiée). À appeler dans la transaction qui le rétrograde ou le supprime :
 * les lignes des administrateurs sont verrouillées (FOR UPDATE), si bien que
 * deux administrateurs qui se retirent leurs droits en même temps passent
 * l'un après l'autre, et le second est refusé.
 * @returns {Promise<boolean>}
 */
async function isLastAdmin(db, id) {
  const result = await db.query(
    'SELECT id, email_verified FROM users WHERE role_id = 1 ORDER BY id FOR UPDATE'
  );
  const isTarget = (row) => Number(row.id) === Number(id);
  return result.rows.some(isTarget)
    && !result.rows.some((row) => !isTarget(row) && row.email_verified);
}

/**
 * Incrémente users.token_version : tous les access tokens déjà émis pour ce
 * compte cessent d'être acceptés par authorize().
 * @returns {Promise<number|null>} nouvelle version, null si l'id n'existe pas
 */
async function bumpTokenVersion(db, id) {
  const result = await db.query(
    'UPDATE users SET token_version = token_version + 1 WHERE id = $1 RETURNING token_version',
    [id]
  );
  return result.rows[0] ? Number(result.rows[0].token_version) : null;
}

/**
 * Lit token_version en verrou partagé (FOR SHARE), dans une transaction : une
 * révocation globale concurrente attend la fin de la transaction, ou l'inverse.
 * @returns {Promise<number|null>} version courante, null si l'id n'existe pas
 */
async function lockTokenVersion(db, id) {
  const result = await db.query('SELECT token_version FROM users WHERE id = $1 FOR SHARE', [id]);
  return result.rows[0] ? Number(result.rows[0].token_version) : null;
}

/** @returns {Promise<boolean>} true si le compte existait */
async function deleteById(db, id) {
  const result = await db.query('DELETE FROM users WHERE id = $1 RETURNING id', [id]);
  return result.rows.length > 0;
}

/**
 * Supprime les comptes non vérifiés depuis plus de 7 jours (les email_tokens
 * suivent par ON DELETE CASCADE). @returns {Promise<number>} comptes supprimés
 */
async function deleteStaleUnverified(db) {
  const result = await db.query(
    `DELETE FROM users
     WHERE email_verified = FALSE
       AND created_at < NOW() - INTERVAL '7 days'`
  );
  return result.rowCount || 0;
}

module.exports = {
  findForLogin,
  findRegistrationState,
  findMailRecipient,
  findSessionUser,
  findContact,
  findPublicById,
  findForExport,
  findWithPassword,
  findAuthState,
  findPage,
  insert,
  renameUnverified,
  reserveLoginAttempt,
  resetFailedLogins,
  activateWithPassword,
  applyEmailChange,
  resetPassword,
  updateProfile,
  adminUpdate,
  isLastAdmin,
  bumpTokenVersion,
  lockTokenVersion,
  deleteById,
  deleteStaleUnverified,
};
