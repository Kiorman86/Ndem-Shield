const mongoose = require('mongoose');
const userSchema = new mongoose.Schema({
  phone_hash: { type: String, required: true, unique: true },
  password_hash: { type: String, required: true },
  contacts: [{ type: mongoose.Schema.Types.ObjectId, ref: 'Contact' }],
  fcm_token: String,
  created_at: { type: Date, default: Date.now }
});
module.exports = mongoose.model('User', userSchema);