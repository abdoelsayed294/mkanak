import 'package:dio/dio.dart';
import 'package:mkanak/core/networking/api_constants.dart';
import 'package:mkanak/features/auth/data/data_source/local/auth_local_data_source.dart';

class AuthInterceptor extends Interceptor {
  final AuthLocalDataSource authLocalDataSource;

  AuthInterceptor({required this.authLocalDataSource});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final requestPath = Uri.parse(options.path).path
        .replaceFirst(RegExp(r'^/'), '');

    final isPublicEndpoint =
        requestPath == ApiConstants.login ||
        requestPath == ApiConstants.register;

    if (isPublicEndpoint) {
      handler.next(options);
      return;
    }

    try {
      final accessToken = await authLocalDataSource.getAccessToken();

      if (accessToken != null && accessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }

      handler.next(options);
    } catch (e) {
      handler.reject(DioException(requestOptions: options, error: e));
    }
  }
}
