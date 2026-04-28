import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'jwt_token';

  static Future<String?> getToken() async =>
      await _storage.read(key: _tokenKey);

  static Future<void> saveToken(String token) async =>
      await _storage.write(key: _tokenKey, value: token);

  static Future<bool> login(String phoneHash, String password) async {
    final res = await http.post(
      Uri.parse('${ApiService.baseUrl.replaceAll('/api/v1', '')}/api/v1/auth/login'),
      body: {'phone_hash': phoneHash, 'password': password},
    );
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      await saveToken(data['token']);
      return true;
    }
    return false;
  }

  static Future<bool> register(String phoneHash, String password) async {
    final res = await http.post(
      Uri.parse('${ApiService.baseUrl.replaceAll('/api/v1', '')}/api/v1/auth/register'),
      body: {'phone_hash': phoneHash, 'password': password},
    );
    if (res.statusCode == 201) {
      final data = json.decode(res.body);
      await saveToken(data['token']);
      return true;
    }
    return false;
  }
}