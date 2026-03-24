import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;
  final GoogleSignIn _googleSignIn;

  AuthCubit(this._authRepository)
    : _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']),
      super(const AuthState(mode: AuthMode.guest, status: AuthStatus.initial));

  /* ================= MODE ================= */

  void switchToGuest() {
    emit(state.copyWith(mode: AuthMode.guest, status: AuthStatus.initial));
  }

  void switchToLogin() {
    emit(state.copyWith(mode: AuthMode.login, status: AuthStatus.initial));
  }

  /* ================= GUEST ================= */

  void updateNickname(String value) {
    emit(state.copyWith(nickname: value));
  }

  Future<void> playAsGuest() async {
    if (!state.canPlayAsGuest) return;

    emit(state.copyWith(status: AuthStatus.loading, isLoading: true));

    try {
      await _authRepository.playAsGuest(state.nickname);

      emit(
        state.copyWith(
          status: AuthStatus.success,
          isLoading: false,
          isGuest: true,
          isAuthenticated: true,
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.failure, isLoading: false));
    }
  }

  /* ================= LOGIN ================= */

  void updateUsername(String value) {
    emit(state.copyWith(username: value));
  }

  void updatePassword(String value) {
    emit(state.copyWith(password: value));
  }

  void updateEmail(String value) {
    emit(state.copyWith(email: value));
  }

  void updateConfirmPassword(String value) {
    emit(state.copyWith(confirmPassword: value));
  }

  Future<void> login() async {
    if (!state.canLogin) return;

    emit(state.copyWith(status: AuthStatus.loading, isLoading: true));

    try {
      await _authRepository.login(state.username, state.password);

      emit(
        state.copyWith(
          status: AuthStatus.success,
          isLoading: false,
          isGuest: false,
          isAuthenticated: true,
        ),
      );
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.failure, isLoading: false));
    }
  }

  /* ================= GOOGLE ================= */

  Future<void> loginWithGoogle() async {
    try {
      emit(state.copyWith(status: AuthStatus.loading));

      final result = await _authRepository.loginWithGoogle();
      if (result == true) {
        emit(
          state.copyWith(
            status: AuthStatus.success,
            isGuest: false,
            isAuthenticated: true,
          ),
        );
      } else {
        emit(state.copyWith(status: AuthStatus.failure));
      }
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.failure));
    }
  }

  /* ================= RESET ================= */

  void resetStatus() {
    emit(state.copyWith(status: AuthStatus.initial, isLoading: false));
  }

  Future<void> signUp() async {
    if (!state.canSignUp) return;

    try {
      emit(state.copyWith(status: AuthStatus.loading, isLoading: true));

      await _authRepository.register(
        state.username,
        state.password,
        state.email,
        state.nickname.isEmpty ? state.username : state.nickname,
      );

      emit(state.copyWith(status: AuthStatus.success, isLoading: false));
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.failure, isLoading: false));
    }
  }

  /* ================= LOGOUT ================= */

  Future<void> logout() async {
    try {
      await _authRepository.logout();

      // Reset state về guest mode
      emit(
        const AuthState(
          mode: AuthMode.guest,
          status: AuthStatus.initial,
          isAuthenticated: false,
          isGuest: false,
        ),
      );
    } catch (e) {
      print("❌ Logout error: $e");
    }
  }

  /* ================= CHECK AUTH STATUS ================= */

  Future<void> checkAuthStatus() async {
    try {
      final userInfo = await _authRepository.getUserInfo();

      if (userInfo != null) {
        final username = userInfo['username'] as String? ?? '';
        final nickname = userInfo['nickname'] as String?;
        final isGuest = userInfo['isGuest'] as bool? ?? false;
        final userId = userInfo['userId'] as String?;

        emit(
          state.copyWith(
            username: username,
            nickname: nickname ?? username,
            isGuest: isGuest,
            isAuthenticated: true,
            userId: userId,
            mode: isGuest ? AuthMode.guest : AuthMode.login,
          ),
        );
      }
    } catch (e) {
      print("❌ Check auth status error: $e");
    }
  }
}
