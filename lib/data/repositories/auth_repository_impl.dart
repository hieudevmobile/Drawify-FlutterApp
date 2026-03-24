import 'package:drawify/core/services/route_persistence_service.dart';
import 'package:drawify/data/datasources/token_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:retrofit/dio.dart';

import '../../domain/repositories/auth_repository.dart';
import '../../service/service.dart';

class AuthRepositoryImpl implements AuthRepository {
  final GoogleSignIn _googleSignIn;
  final Service _authService;
  final TokenStorage _tokenStorage;
  AuthRepositoryImpl(this._googleSignIn, this._authService, this._tokenStorage);

  @override
  Future<bool> loginWithGoogle() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) {
        throw Exception('User cancelled');
      }

      final auth = await account.authentication;
      final accessToken = auth.accessToken;

      if (accessToken == null) {
        throw Exception('Access token null');
      }

      // ✅ In ra access token
      print("Access Token: $accessToken");

      final response = await _authService.googleLogin({"token": accessToken});
      await _tokenStorage.saveTokens(
        accessToken: response.data.accessToken,
        refreshToken: response.data.refreshToken,
      );

      // Lưu user info
      await _tokenStorage.saveUserInfo(
        username: account.displayName ?? account.email,
        nickname: account.displayName,
        isGuest: false,
        userId: account.id,
      );

      print("Response: ${response.data.toJson()}");
      return response.response.statusCode == 200;
    } catch (e) {
      print("❌ Error: $e");
      rethrow;
    }
  }

  @override
  Future<String> login(String username, String password) async {
    try {
      final response = await _authService.login({
        "username": username,
        "password": password,
      });

      if (response.response.statusCode == 200) {
        print("✅ Login successful: ${response.data.toJson()}");
        await _tokenStorage.saveTokens(
          accessToken: response.data.accessToken,
          refreshToken: response.data.refreshToken,
        );

        // Lưu user info
        await _tokenStorage.saveUserInfo(
          username: username,
          isGuest: false,
          userId: response.data.user.id,
        );

        return response.data.accessToken;
      } else {
        throw Exception(
          'Login failed with status: ${response.response.statusCode}',
        );
      }
    } catch (e) {
      print("❌ Login error: $e");
      rethrow;
    }
  }

  @override
  Future<String> playAsGuest(String nickname) async {
    try {
      final response = await _authService.guestLogin({"nickname": nickname});

      if (response.response.statusCode == 200) {
        print("✅ Guest login successful: ${response.data.toJson()}");
        await _tokenStorage.saveAccessToken(
          accessToken: response.data.accessToken,
        );

        // Lưu user info cho guest
        await _tokenStorage.saveUserInfo(
          username: nickname,
          nickname: nickname,
          isGuest: true,
        );

        return response.data.accessToken;
      } else {
        throw Exception(
          'Guest login failed with status: ${response.response.statusCode}',
        );
      }
    } catch (e) {
      print("❌ Guest login error: $e");
      rethrow;
    }
  }

  @override
  Future<String> register(
    String username,
    String password,
    String email,
    String nickname,
  ) async {
    try {
      final response = await _authService.signup({
        "username": username,
        "password": password,
        "email": email,
        "nickname": nickname,
      });

      if (response.response.statusCode == 200 ||
          response.response.statusCode == 201) {
        print("✅ Signup successful: ${response.data.toJson()}");
        return response.data.message;
      } else {
        throw Exception(
          'Signup failed with status: ${response.response.statusCode}',
        );
      }
    } catch (e) {
      print("❌ Signup error: $e");
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      // Xóa tokens khỏi storage
      await _tokenStorage.clearTokens();

      // Đăng xuất khỏi Google nếu đang đăng nhập bằng Google
      await _googleSignIn.signOut();
      final routePersistence = RoutePersistenceService();
      await routePersistence.clearLastRoute();
      print("✅ Logout successful");
    } catch (e) {
      print("❌ Logout error: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>?> getUserInfo() async {
    return await _tokenStorage.getUserInfo();
  }
}
