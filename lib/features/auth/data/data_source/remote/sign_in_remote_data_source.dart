import 'package:mkanak/features/auth/data/models/sign_in_request_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_in_response_dto.dart';

abstract class SignInRemoteDataSource {
  Future<SignInResponseDto> signIn(SignInRequestDto request);
}