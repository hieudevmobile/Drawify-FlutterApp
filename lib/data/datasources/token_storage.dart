import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _userInfoKey = 'user_info';

  // Secure storage cho token & user info nhạy cảm
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      keyCipherAlgorithm:
          KeyCipherAlgorithm.RSA_ECB_OAEPwithSHA_256andMGF1Padding,
      storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  // ─────────────────────────────────────────────────────────────
  // ✅ Token (Sensitive) → Secure Storage
  // ─────────────────────────────────────────────────────────────

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      _secureStorage.write(key: _accessTokenKey, value: accessToken),
      _secureStorage.write(key: _refreshTokenKey, value: refreshToken),
    ]);
  }

  Future<void> saveAccessToken({required String accessToken}) async {
    await _secureStorage.write(key: _accessTokenKey, value: accessToken);
  }

  Future<String?> getAccessToken() async {
    return await _secureStorage.read(key: _accessTokenKey);
  }

  Future<String?> getRefreshToken() async {
    return await _secureStorage.read(key: _refreshTokenKey);
  }

  // ─────────────────────────────────────────────────────────────
  // ✅ User Info (Khi login) → Secure Storage
  // ─────────────────────────────────────────────────────────────

  Future<void> saveUserInfo({
    required String username,
    String? nickname,
    required bool isGuest,
    String? userId,
  }) async {
    final userInfo = {
      'username': username,
      'nickname': nickname,
      'isGuest': isGuest,
      'userId': userId,
    };
    await _secureStorage.write(key: _userInfoKey, value: jsonEncode(userInfo));
  }

  Future<Map<String, dynamic>?> getUserInfo() async {
    final userInfoString = await _secureStorage.read(key: _userInfoKey);
    if (userInfoString != null) {
      return jsonDecode(userInfoString);
    }
    return null;
  }

  // ─────────────────────────────────────────────────────────────
  // ✅ Clear All (Logout)
  // ─────────────────────────────────────────────────────────────

  Future<void> clearTokens() async {
    await Future.wait([
      _secureStorage.delete(key: _accessTokenKey),
      _secureStorage.delete(key: _refreshTokenKey),
      _secureStorage.delete(key: _userInfoKey),
    ]);
  }
}
