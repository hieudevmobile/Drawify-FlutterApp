import 'package:drawify/presentation/bloc/auth_cubit.dart';
import 'package:drawify/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đăng ký thành công!'),
              backgroundColor: Colors.green,
            ),
          );
          context.go('/login');
        } else if (state.status == AuthStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đăng ký thất bại!'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        body: Container(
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

                        BlocBuilder<AuthCubit, AuthState>(
                          builder: (context, state) {
                            return _signUpCard(context, state.isLoading);
                          },
                        ),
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
      ),
    );
  }

  Widget _signUpCard(BuildContext context, bool isLoading) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        return _baseCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    '📝 Đăng Ký',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      context.go('/login');
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Tên đăng nhập
              _buildLabeledField(
                label: 'Tên đăng nhập',
                isRequired: true,
                hint: 'Nhập tên đăng nhập',
                onChanged: (value) {
                  context.read<AuthCubit>().updateUsername(value);
                },
              ),

              const SizedBox(height: 12),

              // Biệt danh (Tùy chọn)
              _buildLabeledField(
                label: 'Biệt danh',
                isRequired: false,
                hint: 'Nhập biệt danh hiển thị',
                onChanged: (value) {
                  context.read<AuthCubit>().updateNickname(value);
                },
              ),

              const SizedBox(height: 12),

              // Email
              _buildLabeledField(
                label: 'Email',
                isRequired: true,
                hint: 'Nhập email',
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) {
                  context.read<AuthCubit>().updateEmail(value);
                },
              ),

              const SizedBox(height: 12),

              // Mật khẩu
              _buildLabeledField(
                label: 'Mật khẩu',
                isRequired: true,
                hint: 'Nhập mật khẩu',
                obscureText: true,
                onChanged: (value) {
                  context.read<AuthCubit>().updatePassword(value);
                },
              ),

              const SizedBox(height: 12),

              // Xác nhận mật khẩu
              _buildLabeledField(
                label: 'Xác nhận mật khẩu',
                isRequired: true,
                hint: 'Nhập lại mật khẩu',
                obscureText: true,
                onChanged: (value) {
                  context.read<AuthCubit>().updateConfirmPassword(value);
                },
              ),

              const SizedBox(height: 16),

              // Hiển thị lỗi nếu password không khớp
              if (state.password.isNotEmpty &&
                  state.confirmPassword.isNotEmpty &&
                  !state.passwordsMatch)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: const [
                      Icon(Icons.error_outline, color: Colors.red, size: 16),
                      SizedBox(width: 4),
                      Text(
                        'Mật khẩu xác nhận không khớp',
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ],
                  ),
                ),

              _button(
                text: isLoading ? 'Đang đăng ký...' : 'Đăng ký',
                icon: Icons.person_add,
                color: state.canSignUp
                    ? const Color(0xFF6CB5FF)
                    : Colors.grey.shade300,
                iconColor: state.canSignUp
                    ? Colors.white
                    : Colors.grey.shade500,
                textColor: state.canSignUp
                    ? Colors.white
                    : Colors.grey.shade600,
                onTap: (!state.canSignUp || isLoading)
                    ? null
                    : () {
                        context.read<AuthCubit>().signUp();
                      },
              ),

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Đã có tài khoản? ',
                    style: TextStyle(color: Colors.black54),
                  ),
                  GestureDetector(
                    onTap: () {
                      context.go('/login');
                    },
                    child: const Text(
                      'Đăng nhập ngay',
                      style: TextStyle(
                        color: Color(0xFF6CB5FF),
                        fontWeight: FontWeight.w600,
                      ),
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

  Widget _buildLabeledField({
    required String label,
    required bool isRequired,
    required String hint,
    bool obscureText = false,
    TextInputType? keyboardType,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: label,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            children: [
              if (isRequired)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(color: Colors.red, fontSize: 14),
                )
              else
                const TextSpan(
                  text: ' (Tùy chọn)',
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          obscureText: obscureText,
          keyboardType: keyboardType,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade400),
            filled: true,
            fillColor: Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFF6CB5FF), width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ],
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
}
