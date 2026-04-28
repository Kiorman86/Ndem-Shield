const mongoose = require('mongoose');
const alertSchema = new mongoose.Schema({
  alert_id: { type: String, required: true, unique: true },
  user_hash: String,
  encrypted_location: String,
  timestamp: Date,
  status: { type: String, enum: ['active', 'resolved'], default: 'active' },
  createdAt: { type: Date, default: Date.now, index: { expires: '1h' } }
});
module.exports = mongoose.model('Alert', alertSchema);