import 'package:drawify/core/services/route_persistence_service.dart';
import 'package:drawify/domain/repositories/auth_repository.dart';
import 'package:drawify/presentation/home/home_screen.dart';
import 'package:drawify/presentation/home_play/roomplays_screen.dart';
import 'package:drawify/presentation/login/login_screen.dart';
import 'package:drawify/presentation/signup/signup_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static final _routePersistence = RoutePersistenceService();

  static Future<GoRouter> initRouter(AuthRepository authRepository) async {
    // Kiểm tra user đã login chưa
    final userInfo = await authRepository.getUserInfo();

    // Nếu chưa login, luôn về /home
    final initialLocation = userInfo == null
        ? '/home'
        : await _getInitialLocation();

    return GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const SignupScreen(),
        ),
        GoRoute(
          path: '/roomplays',
          builder: (context, state) => const RoomPlaysScreen(),
        ),
      ],
      observers: [_RouteObserver()],
    );
  }

  static Future<String> _getInitialLocation() async {
    final lastRoute = await _routePersistence.getLastRoute();
    return lastRoute ?? '/home';
  }
}

class _RouteObserver extends NavigatorObserver {
  final _routePersistence = RoutePersistenceService();

  @override
  void didPush(Route route, Route? previousRoute) {
    _saveCurrentRoute(route);
  }

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) {
    if (newRoute != null) _saveCurrentRoute(newRoute);
  }

  void _saveCurrentRoute(Route route) {
    if (route.settings.name != null) {
      _routePersistence.saveLastRoute(route.settings.name!);
    }
  }
}
