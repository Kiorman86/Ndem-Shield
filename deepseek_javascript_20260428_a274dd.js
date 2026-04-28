const mongoose = require('mongoose');
const contactSchema = new mongoose.Schema({
  user_hash: String,
  phone_encrypted: String,
  name_encrypted: String
});
module.exports = mongoose.model('Contact', contactSchema);