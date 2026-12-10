
import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/verification/domain/entities/resend_otp_request_entity.dart';
import 'package:mkanak/features/verification/domain/entities/resend_otp_response_entity.dart';
import 'package:mkanak/features/verification/domain/repo/verification_repo.dart';

@injectable
class ResendOtpUseCase {
  VerificationRepo verificationRepo;
  ResendOtpUseCase(this.verificationRepo);

  Future<Result<ResendOtpResponseEntity>> resend(ResendOtpRequestEntity request) async {
    return await verificationRepo.resendOtp(request);
  }
}