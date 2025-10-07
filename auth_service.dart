import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'models.dart';
import 'web_storage_service.dart'; // Changed from database_service.dart

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  User? _currentUser;
  User? get currentUser => _currentUser;

  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  Future<bool> register(String name, String email, String password, String phone) async {
    try {
      if (await WebStorageService.isEmailExists(email)) return false;
      final hashedPassword = _hashPassword(password);
      final user = User(name: name, email: email, password: hashedPassword, phone: phone);
      return await WebStorageService.saveUser(user);
    } catch (e) {
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      final hashedPassword = _hashPassword(password);
      final user = await WebStorageService.loginUser(email, hashedPassword);
      if (user != null) {
        _currentUser = user;
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    await WebStorageService.logout();
  }
}
