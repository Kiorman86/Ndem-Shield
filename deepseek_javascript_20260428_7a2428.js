require('dotenv').config();
const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');

const authRoutes = require('./routes/auth');
const alertRoutes = require('./routes/alert');
const guardianRoutes = require('./routes/guardian');

const app = express();
app.use(cors());
app.use(express.json());

// Connexion MongoDB
mongoose.connect(process.env.MONGODB_URI)
  .then(() => console.log('MongoDB connecté'))
  .catch(err => console.error(err));

app.use('/api/v1', authRoutes);
app.use('/api/v1', alertRoutes);
app.use('/api/v1', guardianRoutes);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Serveur Ndem Shield sur le port ${PORT}`));