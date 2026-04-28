const express = require('express');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const User = require('../models/User');
const router = express.Router();

// Inscription
router.post('/auth/register', async (req, res) => {
  try {
    const { phone_hash, password } = req.body;
    const existing = await User.findOne({ phone_hash });
    if (existing) return res.status(400).json({ error: 'Utilisateur déjà existant' });

    const password_hash = await bcrypt.hash(password, 10);
    const user = new User({ phone_hash, password_hash });
    await user.save();

    const token = jwt.sign({ phone_hash }, process.env.JWT_SECRET, { expiresIn: '30d' });
    res.status(201).json({ token });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Connexion
router.post('/auth/login', async (req, res) => {
  try {
    const { phone_hash, password } = req.body;
    const user = await User.findOne({ phone_hash });
    if (!user) return res.status(401).json({ error: 'Identifiants invalides' });

    const valid = await bcrypt.compare(password, user.password_hash);
    if (!valid) return res.status(401).json({ error: 'Identifiants invalides' });

    const token = jwt.sign({ phone_hash }, process.env.JWT_SECRET, { expiresIn: '30d' });
    res.json({ token });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;