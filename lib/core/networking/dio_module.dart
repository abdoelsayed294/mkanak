import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/api_constants.dart';
import 'package:mkanak/core/networking/api_service.dart';
import 'package:mkanak/core/networking/auth_interceptor.dart';
import 'package:mkanak/features/auth/data/data_source/local/auth_local_data_source.dart';

@module
abstract class DioModule {
  @lazySingleton
  Dio dio(AuthLocalDataSource authLocalDataSource) {
    final dio = Dio();

    dio.options
      ..baseUrl = ApiConstants.baseUrl
      ..connectTimeout = const Duration(seconds: 30)
      ..receiveTimeout = const Duration(seconds: 30)
      ..headers = {'Content-Type': 'application/json'};

    dio.interceptors.add(
      AuthInterceptor(authLocalDataSource: authLocalDataSource),
    );

    return dio;
  }

  @lazySingleton
  ApiService apiService(Dio dio) => ApiService(dio);

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();
}
