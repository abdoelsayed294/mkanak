import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_request_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_response_entity.dart';

abstract class SignInRepo {
  Future<Result<SignInResponseEntity>> signIn(SignInRequestEntity request);
}
