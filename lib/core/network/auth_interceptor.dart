import 'package:dio/dio.dart';
import 'package:drawify/data/datasources/token_storage.dart';

class AuthInterceptor extends Interceptor {
  final Dio _dio;
  final TokenStorage _tokenStorage;

  AuthInterceptor(this._dio, this._tokenStorage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Bỏ qua các endpoint không cần token
    final skipAuth = [
      '/login',
      '/signup',
      '/guest-login',
      '/auth/google-login',
    ];
    if (skipAuth.any((path) => options.path.contains(path))) {
      return handler.next(options);
    }

    // Thêm access token vào header
    final accessToken = await _tokenStorage.getAccessToken();
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }

    return handler.next(options);
  }

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) async {
    // Nếu lỗi 401 (Unauthorized) thì refresh token
    if (err.response?.statusCode == 401) {
      final refreshToken = await _tokenStorage.getRefreshToken();

      if (refreshToken != null) {
        try {
          // Gọi API refresh token
          final response = await _dio.post(
            '/auth/refresh-token',
            data: {'refreshToken': refreshToken},
          );

          if (response.statusCode == 200) {
            // Lưu access token mới
            final newAccessToken = response.data['accessToken'];
            await _tokenStorage.saveAccessToken(accessToken: newAccessToken);

            // Retry request ban đầu với token mới
            final options = err.requestOptions;
            options.headers['Authorization'] = 'Bearer $newAccessToken';

            final retryResponse = await _dio.fetch(options);
            return handler.resolve(retryResponse);
          }
        } catch (e) {
          print('❌ Refresh token failed: $e');
          // Clear tokens nếu refresh thất bại
          await _tokenStorage.clearTokens();
          return handler.reject(err);
        }
      }
    }

    return handler.next(err);
  }
}
