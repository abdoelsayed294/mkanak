
import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_request_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_response_entity.dart';
import 'package:mkanak/features/auth/domain/repo/sign_up_repo.dart';

@injectable
class SignUpUseCase {
  final SignUpRepo signUpRepo;
  SignUpUseCase(this.signUpRepo);

  Future<Result<SignUpResponseEntity>> execute(SignUpRequestEntity request) {
    return signUpRepo.signUp(request);
  }
}