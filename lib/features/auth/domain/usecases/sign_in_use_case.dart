import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_request_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_response_entity.dart';
import 'package:mkanak/features/auth/domain/repo/sign_in_repo.dart';

@Injectable()
class SignInUseCase {
  final SignInRepo signInRepo;
  SignInUseCase({required this.signInRepo});
  Future<Result<SignInResponseEntity>> execute(SignInRequestEntity request) {
    return signInRepo.signIn(request);
  }
}
