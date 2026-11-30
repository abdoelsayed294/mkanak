import 'package:mkanak/core/networking/api_error_model.dart';

class Failure {
  final String message;
  final int? statusCode;
  final String? code;
  final ApiErrorModel? error;

  Failure({
    required this.message,
    this.statusCode,
    this.code,
    this.error,
  });

  Map<String, List<String>> get fieldErrors => error?.fieldErrors ?? const {};

  String? fieldError(String field) => fieldErrors[field]?.firstOrNull;

  String get fullMessage =>
      {message, ...fieldErrors.values.expand((e) => e)}.join('\n');

  bool get isUnauthorized => statusCode == 401;
  bool get isNoConnection => code == 'noInternetError';
}