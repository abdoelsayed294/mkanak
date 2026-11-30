import 'package:mkanak/features/auth/data/models/sign_up_request_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_up_response_dto.dart';

abstract class SignUpRemoteDataSource {
  Future<SignUpResponseDto> signUp(SignUpRequestDto request);
}