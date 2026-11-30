import 'package:dio/dio.dart';
import 'package:mkanak/core/networking/api_constants.dart';
import 'package:mkanak/core/networking/Failure.dart';
import 'package:mkanak/core/networking/api_error_model.dart';

class ApiErrorHandler {
  ApiErrorHandler._();

  static Failure handle(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.transformTimeout:
          return _create(
            ApiErrors.timeoutError,
            'Connection timed out, please try again',
          );
        case DioExceptionType.connectionError:
          return _create(
            ApiErrors.noInternetError,
            'No internet connection, please check your network',
          );
        case DioExceptionType.cancel:
          return _create(ApiErrors.defaultError, 'Request was cancelled');
        case DioExceptionType.badCertificate:
          return _create(ApiErrors.defaultError, 'Secure connection failed');
        case DioExceptionType.badResponse:
          return _fromResponse(error.response);
        case DioExceptionType.unknown:
          return _create(
            ApiErrors.unknownError,
            'Something went wrong, please try again',
          );
      }
    }
    return _create(ApiErrors.unknownError, 'Unexpected error occurred');
  }

  static Failure _fromResponse(Response? response) {
    final status = response?.statusCode;
    final code = _codeFor(status);
    final fallback = _defaultMessageFor(status);
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      final model = ApiErrorModel.fromJson(data);
      return Failure(
        message: model.firstMessage ?? fallback,
        statusCode: status,
        code: code,
        error: model,
      );
    }

    if (data is List && data.isNotEmpty && data.first is String) {
      return Failure(
        message: data.first as String,
        statusCode: status,
        code: code,
      );
    }

    return Failure(message: fallback, statusCode: status, code: code);
  }

  static String _codeFor(int? status) {
    switch (status) {
      case 400:
        return ApiErrors.badRequestError;
      case 401:
        return ApiErrors.unauthorizedError;
      case 403:
        return ApiErrors.forbiddenError;
      case 404:
        return ApiErrors.notFoundError;
      case 409:
        return ApiErrors.conflictError;
      case 204:
        return ApiErrors.noContent;
      default:
        return (status != null && status >= 500)
            ? ApiErrors.internalServerError
            : ApiErrors.defaultError;
    }
  }

  static String _defaultMessageFor(int? status) {
    switch (status) {
      case 400:
        return 'Invalid data, please check your input';
      case 401:
        return 'Unauthorized, please log in again';
      case 403:
        return 'You do not have permission to do this';
      case 404:
        return 'Requested resource was not found';
      case 409:
        return 'This data already exists';
      case 429:
        return 'Too many requests, please try again later';
      default:
        return (status != null && status >= 500)
            ? 'Server error, please try again later'
            : 'Something went wrong, please try again';
    }
  }

  static Failure _create(String code, String message) =>
      Failure(message: message, code: code);
}