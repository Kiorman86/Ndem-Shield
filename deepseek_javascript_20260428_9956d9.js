const mongoose = require('mongoose');
const guardianSchema = new mongoose.Schema({
  phone_encrypted: String,
  zone: {
    type: { type: String, default: 'Point' },
    coordinates: [Number]  // [longitude, latitude]
  },
  verified: { type: Boolean, default: false },
  active: { type: Boolean, default: true }
});
guardianSchema.index({ zone: '2dsphere' });
module.exports = mongoose.model('Guardian', guardianSchema);