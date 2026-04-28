import 'package:http/http.dart' as http;
import 'dart:convert';
import 'auth_service.dart';
import 'encryption_service.dart';

class ApiService {
  static const baseUrl = 'http://10.0.2.2:3000/api/v1'; // Émulateur Android
  // Pour un téléphone réel, utilisez l'IP locale de votre PC

  static Future<bool> sendAlert(double? lat, double? lon) async {
    final token = await AuthService.getToken();
    if (token == null) return false;

    String encryptedLoc = 'NO_GPS';
    if (lat != null && lon != null) {
      encryptedLoc = EncryptionService.encryptWithServerPublicKey('$lat,$lon');
    }

    try {
      final res = await http.post(
        Uri.parse('$baseUrl/alert/trigger'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({
          'encrypted_location': encryptedLoc,
          'timestamp': DateTime.now().toUtc().toIso8601String(),
        }),
      );
      return res.statusCode == 202;
    } catch (e) {
      return false;
    }
  }
}