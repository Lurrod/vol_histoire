'use strict';
const { Router } = require('express');
const { isValidEmail, isValidString, isOptionalString } = require('../validators');
const verifyHcaptcha = require('../middleware/hcaptcha');
const { isValidDbId } = require('../middleware/input-guards');
const airplanesRepo = require('../repositories/airplanes');
const { buildDetailsPath } = require('../utils/url');
const { SITE_URL } = require('../utils/ssr-head');
const logger = require('../logger');

const VALID_SUBJECTS = ['general', 'bug', 'contrib', 'partner', 'other'];
const CONTACT_TO = process.env.CONTACT_EMAIL || process.env.MAIL_USER || 'vdh@titouan-borde.com';

const NAME_MAX = 100;
const SUBJECT_LABELS = {
  general: 'Question générale',
  bug: 'Signalement de bug',
  contrib: 'Contribution',
  partner: 'Partenariat',
  other: 'Autre',
};

const isBlank = (value) => value == null || value === '';

/**
 * Message du premier champ invalide, ou null.
 * name : champ unique du formulaire (2026-11-21) ; firstname/lastname : ancien
 * formulaire, encore accepté. aircraft_id : « fiche concernée », facultatif.
 */
function contactError(body) {
  if (!isValidEmail(body.email)) return 'Adresse email invalide.';
  if (!isValidString(body.message, 5000)) return 'Le message est requis (5000 caractères max).';
  if (body.subject && !VALID_SUBJECTS.includes(body.subject)) return 'Sujet invalide.';
  if (!isBlank(body.name) && !isValidString(body.name, NAME_MAX)) return 'Nom invalide (100 caractères max).';
  // Un nombre ou un objet faisait échouer .trim() plus bas : 500 au lieu de 400 (JS-001).
  if (![body.firstname, body.lastname].every((v) => isOptionalString(v, NAME_MAX))) {
    return 'Nom invalide (100 caractères max).';
  }
  if (!isBlank(body.aircraft_id) && !isValidDbId(body.aircraft_id)) return 'Fiche invalide.';
  return null;
}

/** Nom de l'expéditeur : champ unique, sinon prénom et nom, sinon « Anonyme ». */
function senderName({ name, firstname, lastname }) {
  const parts = [name].concat(isBlank(name) ? [firstname, lastname] : []);
  return parts.map((v) => (v || '').trim()).filter(Boolean).join(' ') || 'Anonyme';
}

/**
 * Fiche concernée : en tête du message, avec son lien. Nom et lien sont relus
 * en base, jamais recopiés du formulaire. Fiche inconnue ou base indisponible :
 * message envoyé sans cette ligne.
 */
async function aircraftLine(getPool, aircraftId) {
  if (isBlank(aircraftId)) return '';
  try {
    const aircraft = await airplanesRepo.findNameById(getPool(), Number(aircraftId));
    return aircraft
      ? `Fiche concernée : ${aircraft.name} — ${SITE_URL}${buildDetailsPath(aircraft.id, aircraft.name)}\n\n`
      : '';
  } catch (err) {
    logger.warn('Contact : fiche concernée illisible', { error: err.message });
    return '';
  }
}

function createContactRouter(getPool, { contactLimiter, mailer }) {
  const router = Router();

  router.post('/contact', contactLimiter, verifyHcaptcha, async (req, res) => {
    const invalid = contactError(req.body);
    if (invalid) return res.status(400).json({ message: invalid });

    const { email, message } = req.body;
    const subject = req.body.subject || 'general';
    const intro = await aircraftLine(getPool, req.body.aircraft_id);
    try {
      await mailer.sendContactEmail({
        to: CONTACT_TO,
        replyTo: email,
        name: senderName(req.body),
        email,
        subject: SUBJECT_LABELS[subject],
        message: intro + message.trim(),
      });

      logger.info('Email de contact envoyé', { from: email, subject });
      return res.json({ message: 'Message envoyé avec succès.' });
    } catch (err) {
      logger.error('Erreur envoi email contact', { error: err.message });
      return res.status(500).json({ message: 'Erreur lors de l\'envoi du message.' });
    }
  });

  return router;
}

module.exports = createContactRouter;
