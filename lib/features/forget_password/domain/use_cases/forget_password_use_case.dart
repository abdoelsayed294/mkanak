import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_request_entity.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_response_entity.dart';
import 'package:mkanak/features/forget_password/domain/repo/forget_password_repo.dart';

@injectable
class ForgetPasswordUseCase {
  final ForgetPasswordRepo forgetPasswordRepo;

  ForgetPasswordUseCase({required this.forgetPasswordRepo});

  Future<Result<ForgetPasswordResponseEntity>> execute(ForgetPasswordRequestEntity request) {
    return forgetPasswordRepo.forgetPassword(request);
  }
}