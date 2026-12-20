import 'package:mkanak/features/forget_password/data/models/forget_password_request_dto.dart';
import 'package:mkanak/features/forget_password/data/models/forget_password_response_dto.dart';

abstract class ForgetPasswordRemoteDataSource {
  Future<ForgetPasswordResponseDto> forgetPassword(ForgetPasswordRequestDto request);
}