import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_request_entity.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_response_entity.dart';

abstract class ForgetPasswordRepo {
  Future<Result<ForgetPasswordResponseEntity>> forgetPassword(ForgetPasswordRequestEntity request);
}