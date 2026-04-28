const express = require('express');
const crypto = require('crypto');
const jwt = require('jsonwebtoken');
const { body, validationResult } = require('express-validator');
const User = require('../models/User');
const Alert = require('../models/Alert');
const { decryptLocation } = require('../services/crypto');
const { escaladeAlerte } = require('../services/escalation');
const router = express.Router();

// Middleware JWT
function authenticate(req, res, next) {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];
  if (!token) return res.status(401).json({ error: 'Accès non autorisé' });

  jwt.verify(token, process.env.JWT_SECRET, (err, user) => {
    if (err) return res.status(403).json({ error: 'Token invalide' });
    req.user = user;
    next();
  });
}

router.post('/alert/trigger', authenticate, [
  body('encrypted_location').isString().notEmpty(),
  body('timestamp').isISO8601()
], async (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) return res.status(400).json({ errors: errors.array() });

  const { encrypted_location, timestamp } = req.body;
  const user_hash = req.user.phone_hash;

  // Vérifier l'utilisateur
  const user = await User.findOne({ phone_hash: user_hash });
  if (!user) return res.status(401).json({ error: 'Utilisateur inconnu' });

  // Anti-rejeu : 5 minutes
  const alertTime = new Date(timestamp);
  if (Date.now() - alertTime.getTime() > 5 * 60 * 1000)
    return res.status(400).json({ error: 'Alerte expirée' });

  // Déduplication
  const existing = await Alert.findOne({ user_hash, status: 'active' });
  if (existing) return res.status(409).json({ error: 'Alerte déjà en cours' });

  // Déchiffrer la localisation
  let lat, lon;
  try {
    const coords = decryptLocation(encrypted_location);
    [lat, lon] = coords.split(',').map(Number);
  } catch (e) {
    return res.status(400).json({ error: 'Localisation invalide' });
  }

  const alertEvent = new Alert({
    alert_id: crypto.randomUUID(),
    user_hash,
    encrypted_location,
    timestamp: alertTime,
    status: 'active',
    createdAt: new Date()
  });
  await alertEvent.save();

  // Escalade asynchrone
  escaladeAlerte({ alert_id: alertEvent.alert_id, user_hash, lat, lon, fcm_token: user.fcm_token });

  res.status(202).json({ alert_id: alertEvent.alert_id });
});

module.exports = router;