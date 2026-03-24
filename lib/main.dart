import 'package:dio/dio.dart';
import 'package:drawify/core/network/auth_interceptor.dart';
import 'package:drawify/data/datasources/token_storage.dart';
import 'package:drawify/presentation/bloc/auth_cubit.dart';
import 'package:drawify/presentation/bloc/room_cubit.dart';
import 'package:drawify/routes.dart';
import 'package:drawify/service/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/room_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/room_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final tokenStorage = TokenStorage();
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://nhom33-chude9-cnweb.onrender.com',
      connectTimeout: 10000,
      receiveTimeout: 10000,
    ),
  );

  dio.interceptors.add(AuthInterceptor(dio, tokenStorage));

  final authService = Service(dio);
  final googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

  final authRepository = AuthRepositoryImpl(
    googleSignIn,
    authService,
    tokenStorage,
  );
  final roomRepository = RoomRepositoryImpl(authService);

  runApp(MyApp(authRepository: authRepository, roomRepository: roomRepository));
}

class MyApp extends StatefulWidget {
  final AuthRepository authRepository;
  final RoomRepository roomRepository;

  const MyApp({
    super.key,
    required this.authRepository,
    required this.roomRepository,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Future<GoRouter> _routerFuture;

  @override
  void initState() {
    super.initState();
    _routerFuture = AppRoutes.initRouter(widget.authRepository);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GoRouter>(
      future: _routerFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        return MultiBlocProvider(
          providers: [
            BlocProvider<AuthCubit>(
              create: (_) =>
                  AuthCubit(widget.authRepository)..checkAuthStatus(),
            ),
            BlocProvider(create: (context) => RoomCubit(widget.roomRepository)),
          ],
          child: MaterialApp.router(
            title: "Drawify",
            debugShowCheckedModeBanner: false,
            routerConfig: snapshot.data!,
          ),
        );
      },
    );
  }
}
