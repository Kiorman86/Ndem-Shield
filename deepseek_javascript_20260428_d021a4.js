const { decryptLocation, decryptPhone } = require('./crypto');
const { sendConfirmation } = require('./fcm');
const User = require('../models/User');
const Alert = require('../models/Alert');
const Guardian = require('../models/Guardian');

// Twilio
const twilio = require('twilio')(process.env.TWILIO_ACCOUNT_SID, process.env.TWILIO_AUTH_TOKEN);
const fromPhone = process.env.TWILIO_PHONE_NUMBER;

async function sendSms(to, body) {
  try {
    await twilio.messages.create({ body, to, from: fromPhone });
  } catch (err) {
    console.error('Erreur SMS:', err);
  }
}

async function escaladeAlerte({ alert_id, user_hash, lat, lon, fcm_token }) {
  const user = await User.findOne({ phone_hash: user_hash }).populate('contacts');
  if (!user) return;

  // 1. Envoyer SMS aux contacts de confiance
  for (const contact of user.contacts) {
    const phone = decryptPhone(contact.phone_encrypted);
    await sendSms(phone, `URGENCE: Votre proche a besoin d'aide. Position : https://maps.google.com/?q=${lat},${lon}`);
  }

  // 2. Anges gardiens proches (vérifiés seulement)
  const guardians = await Guardian.find({
    active: true,
    verified: true,
    zone: {
      $near: {
        $geometry: { type: 'Point', coordinates: [lon, lat] },
        $maxDistance: 500  // mètres
      }
    }
  });
  for (const g of guardians) {
    const phone = decryptPhone(g.phone_encrypted);
    await sendSms(phone, 'ALERTE SILENCIEUSE dans votre quartier. Soyez vigilant.');
  }

  // 3. Envoyer la confirmation discrète à la victime via Firebase
  await sendConfirmation(fcm_token);

  // 4. Marquer l'alerte comme résolue (pour TTL)
  await Alert.updateOne({ alert_id }, { status: 'resolved' });
}

module.exports = { escaladeAlerte };