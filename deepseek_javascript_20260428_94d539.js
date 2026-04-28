const crypto = require('crypto');

// Déchiffrement de la localisation avec la clé privée du serveur (simulé ici)
function decryptLocation(encrypted) {
  // Pour le prototype, on retourne une chaîne factice. En production, utiliser RSA.
  // Exemple avec une clé privée réelle :
  // const decrypted = crypto.privateDecrypt(privateKey, Buffer.from(encrypted, 'base64'));
  // return decrypted.toString('utf8');
  if (encrypted === 'NO_GPS') return '0,0';
  return '3.848,11.502'; // coordonnées de Douala (fictif)
}

function decryptPhone(encrypted) {
  // Idem, à implémenter avec AES
  return encrypted;
}

module.exports = { decryptLocation, decryptPhone };