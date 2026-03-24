import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../bloc/auth_cubit.dart';
import '../bloc/auth_state.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đăng nhập thành công!'),
              backgroundColor: Colors.green,
            ),
          );
          context.push('/roomplays');
        } else if (state.status == AuthStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đăng nhập thất bại!'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        body: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            return Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFEAF4FF), Color(0xFFF3FAF6)],
                    ),
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                _header(),
                                const SizedBox(height: 32),
                                if (state.mode == AuthMode.guest)
                                  _guestCard(context)
                                else
                                  _loginCard(context, state.isLoading),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 30),
                          child: _footer(),
                        ),
                      ],
                    ),
                  ),
                ),

                if (state.isLoading) _loadingOverlay(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _guestCard(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return _baseCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '→ Khách',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              TextField(
                onChanged: (value) {
                  context.read<AuthCubit>().updateNickname(value);
                },
                decoration: InputDecoration(
                  hintText: 'Nhập biệt danh của bạn...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _button(
                      text: state.isLoading ? 'Đang vào phòng...' : 'Chơi ngay',
                      icon: state.isLoading
                          ? Icons.hourglass_top
                          : Icons.play_arrow,
                      color: (state.canPlayAsGuest && !state.isLoading)
                          ? const Color(0xFFB6DCFF)
                          : Colors.grey.shade300,
                      iconColor: (state.canPlayAsGuest && !state.isLoading)
                          ? Colors.blue
                          : Colors.grey,
                      textColor: (state.canPlayAsGuest && !state.isLoading)
                          ? Colors.black
                          : Colors.grey,
                      onTap: (state.canPlayAsGuest && !state.isLoading)
                          ? () => context.read<AuthCubit>().playAsGuest()
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _button(
                      text: 'Đăng nhập',
                      icon: Icons.login,
                      color: const Color(0xFFFFE6A6),
                      iconColor: Colors.orange,
                      textColor: Colors.black,
                      onTap: state.isLoading
                          ? null
                          : () => context.read<AuthCubit>().switchToLogin(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _loginCard(BuildContext context, bool isLoading) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return _baseCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  const Text(
                    '👤 Đăng Nhập',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      context.read<AuthCubit>().switchToGuest();
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),
              TextField(
                onChanged: (value) {
                  context.read<AuthCubit>().updateUsername(value);
                },
                decoration: InputDecoration(
                  hintText: 'Tên đăng nhập',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                obscureText: true,
                onChanged: (value) {
                  context.read<AuthCubit>().updatePassword(value);
                },
                decoration: InputDecoration(
                  hintText: 'Mật khẩu',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              _button(
                text: isLoading ? 'Đang đăng nhập...' : 'Đăng nhập',
                icon: Icons.login,
                color: state.canLogin
                    ? const Color(0xFF6CB5FF)
                    : Colors.grey.shade300,
                iconColor: state.canLogin ? Colors.white : Colors.grey.shade500,
                textColor: state.canLogin ? Colors.white : Colors.grey.shade600,
                onTap: (!state.canLogin || isLoading)
                    ? null
                    : () {
                        context.read<AuthCubit>().login();
                      },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Chưa có tài khoản? ',
                    style: TextStyle(color: Colors.black54),
                  ),
                  GestureDetector(
                    onTap: () {
                      // context.read<AuthCubit>().switchToRegister();
                      context.go('/register');
                    },
                    child: const Text(
                      'Đăng ký ngay',
                      style: TextStyle(
                        color: Color(0xFF6CB5FF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _divider(),
              const SizedBox(height: 16),
              _socialLogin(context),
            ],
          ),
        );
      },
    );
  }

  Widget _baseCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12),
        ],
      ),
      child: child,
    );
  }

  Widget _inputField(String hint, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _button({
    required String text,
    required Color color,
    required IconData icon,
    required Color iconColor,
    required Color textColor,
    VoidCallback? onTap,
  }) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        elevation: 0,
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Column(
      children: const [
        Icon(Icons.palette, size: 40, color: Colors.blue),
        SizedBox(height: 8),
        Text(
          'Drawify',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        Text('Vẽ, đoán và cười thả ga!'),
      ],
    );
  }

  Widget _footer() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.language),
        SizedBox(width: 16),
        Icon(Icons.volume_up),
        SizedBox(width: 16),
        Icon(Icons.settings),
      ],
    );
  }

  Widget _socialLogin(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _socialButton(
          icon: SvgPicture.asset(
            'assets/icons/google.svg',
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(
              Color(0xFF4285F4), // 👈 Facebook Blue
              BlendMode.srcIn,
            ),
          ),
          onTap: () {
            context.read<AuthCubit>().loginWithGoogle();
          },
        ),
        const SizedBox(width: 16),
        _socialButton(
          icon: SvgPicture.asset(
            'assets/icons/facebook.svg',
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(
              Color(0xFF1877F2), // 👈 Facebook Blue
              BlendMode.srcIn,
            ),
          ),
          onTap: () {},
        ),
      ],
    );
  }

  Widget _socialButton({required Widget icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
          ],
        ),
        child: Center(child: icon),
      ),
    );
  }

  Widget _divider() {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.grey.shade300)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text('hoặc', style: TextStyle(color: Colors.black45)),
        ),
        Expanded(child: Divider(color: Colors.grey.shade300)),
      ],
    );
  }

  Widget _loadingOverlay() {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.25),
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text(
                'Đang xử lý...',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
