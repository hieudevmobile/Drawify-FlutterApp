abstract class AuthRepository {
  /// Google Sign-In flow
  Future<bool> loginWithGoogle();

  /// Login bằng tài khoản thường
  Future<String> login(String username, String password);

  /// Login bằng khách
  Future<String> playAsGuest(String nickname);

  /// Đăng ký
  Future<String> register(
    String username,
    String password,
    String email,
    String nickname,
  );

  /// Logout - xóa tokens
  Future<void> logout();

  /// Lấy user info từ storage
  Future<Map<String, dynamic>?> getUserInfo();
}
