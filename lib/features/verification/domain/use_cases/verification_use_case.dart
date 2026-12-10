import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/verification/domain/entities/verification_request_entity.dart';
import 'package:mkanak/features/verification/domain/entities/verification_response_entity.dart';
import 'package:mkanak/features/verification/domain/repo/verification_repo.dart';

@injectable
class VerificationUseCase {
  final VerificationRepo verificationRepo;

  VerificationUseCase(this.verificationRepo);

  Future<Result<VerificationResponseEntity>> verifyEmail(VerificationRequestEntity body) {
    return verificationRepo.verifyEmail(body);
  }
}