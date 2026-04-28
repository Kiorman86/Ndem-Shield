const express = require('express');
const router = express.Router();
const Guardian = require('../models/Guardian');
const jwt = require('jsonwebtoken');

// Middleware admin (simplifié : vérifie un secret)
function authenticateAdmin(req, res, next) {
  const token = req.headers['x-admin-token'];
  if (token !== process.env.ADMIN_SECRET) return res.status(403).json({ error: 'Accès refusé' });
  next();
}

// Inscription d'un ange gardien (volontaire)
router.post('/guardian/register', async (req, res) => {
  try {
    const { phone_encrypted, lat, lon } = req.body;
    const guardian = new Guardian({
      phone_encrypted,
      zone: { type: 'Point', coordinates: [lon, lat] }
    });
    await guardian.save();
    res.status(201).json({ message: 'Inscription réussie. En attente de vérification.' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Vérifier un ange gardien (admin seulement)
router.patch('/guardian/verify', authenticateAdmin, async (req, res) => {
  const { guardian_id } = req.body;
  await Guardian.findByIdAndUpdate(guardian_id, { verified: true });
  res.json({ message: 'Ange gardien vérifié' });
});

module.exports = router;