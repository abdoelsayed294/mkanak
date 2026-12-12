class ApiConstants {
  ApiConstants._();

  static const String baseUrl = String.fromEnvironment('BASE_URL');

  // Endpoints
  static const String register = 'api/register/';
  static const String login = 'api/login/';
  static const String verify = 'api/verify-email/';
  static const String resendOtp = 'api/resend_otp/';
  static const String forgetPassword = 'api/forgot_password/';
}

class ApiErrors {
  ApiErrors._();

  static const String badRequestError = 'badRequestError';
  static const String noContent = 'noContent';
  static const String forbiddenError = 'forbiddenError';
  static const String unauthorizedError = 'unauthorizedError';
  static const String notFoundError = 'notFoundError';
  static const String conflictError = 'conflictError';
  static const String internalServerError = 'internalServerError';
  static const String unknownError = 'unknownError';
  static const String timeoutError = 'timeoutError';
  static const String defaultError = 'defaultError';
  static const String cacheError = 'cacheError';
  static const String noInternetError = 'noInternetError';
}
