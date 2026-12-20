import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_request_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_response_entity.dart';

abstract class SignUpRepo {
  Future<Result<SignUpResponseEntity>> signUp(SignUpRequestEntity request);
}