import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/api_constants.dart';
import 'package:mkanak/core/networking/api_service.dart';

@module
abstract class DioModule {
  @lazySingleton
  Dio dio() {
    final dio = Dio();
    dio.options
      ..baseUrl = ApiConstants.baseUrl
      ..connectTimeout = const Duration(seconds: 30)
      ..receiveTimeout = const Duration(seconds: 30)
      ..headers = {'Content-Type': 'application/json'};
    return dio;
  }

  @lazySingleton
  ApiService apiService(Dio dio) => ApiService(dio);
}