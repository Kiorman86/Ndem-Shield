const admin = require('firebase-admin');

// Initialiser Firebase Admin (si pas déjà fait)
if (!admin.apps.length) {
  admin.initializeApp({
    credential: admin.credential.cert({
      projectId: process.env.FIREBASE_PROJECT_ID,
      clientEmail: process.env.FIREBASE_CLIENT_EMAIL,
      privateKey: process.env.FIREBASE_PRIVATE_KEY.replace(/\\n/g, '\n')
    })
  });
}

async function sendConfirmation(fcmToken) {
  if (!fcmToken) return;
  const message = {
    data: { type: 'confirmation' },
    token: fcmToken,
    android: { priority: 'high' }
  };
  try {
    await admin.messaging().send(message);
    console.log('Confirmation FCM envoyée');
  } catch (err) {
    console.error('Erreur FCM:', err);
  }
}

module.exports = { sendConfirmation };