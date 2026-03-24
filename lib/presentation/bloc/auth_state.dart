enum AuthMode { guest, login }

enum AuthStatus { initial, loading, success, failure }

class AuthState {
  final AuthMode mode;
  final AuthStatus status;
  final bool isLoading;
  final String nickname;
  final String username;
  final String password;
  final String confirmPassword;
  final String email;
  final String? userId;
  final bool isGuest;
  final bool isAuthenticated;

  const AuthState({
    required this.mode,
    this.status = AuthStatus.initial,
    this.isLoading = false,
    this.nickname = '',
    this.username = '',
    this.password = '',
    this.confirmPassword = '',
    this.email = '',
    this.userId,
    this.isGuest = false,
    this.isAuthenticated = false,
  });

  bool get canPlayAsGuest => nickname.trim().isNotEmpty;

  bool get canLogin => username.trim().isNotEmpty && password.trim().isNotEmpty;

  bool get passwordsMatch => password.isNotEmpty && password == confirmPassword;

  bool get canSignUp =>
      username.trim().isNotEmpty &&
      email.trim().isNotEmpty &&
      password.trim().isNotEmpty &&
      confirmPassword.trim().isNotEmpty &&
      passwordsMatch;

  String get displayName => isGuest ? nickname : username;
  String get userRole => isGuest ? 'Khách' : 'Thành viên';

  AuthState copyWith({
    AuthMode? mode,
    AuthStatus? status,
    bool? isLoading,
    String? nickname,
    String? username,
    String? password,
    String? confirmPassword,
    String? email,
    String? userId,
    bool? isGuest,
    bool? isAuthenticated,
  }) {
    return AuthState(
      mode: mode ?? this.mode,
      status: status ?? this.status,
      isLoading: isLoading ?? this.isLoading,
      nickname: nickname ?? this.nickname,
      username: username ?? this.username,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      email: email ?? this.email,
      userId: userId ?? this.userId,
      isGuest: isGuest ?? this.isGuest,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}
