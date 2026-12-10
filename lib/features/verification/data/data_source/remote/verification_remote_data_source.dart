import 'package:mkanak/features/verification/data/models/resend_otp_request_dto.dart';
import 'package:mkanak/features/verification/data/models/resend_otp_response_dto.dart';
import 'package:mkanak/features/verification/data/models/verification_request_dto.dart';
import 'package:mkanak/features/verification/data/models/verification_response_dto.dart';

abstract class VerificationRemoteDataSource {
  Future<VerificationResponseDto> verifyEmail(VerificationRequestDto request);
  Future<ResendOtpResponseDto> resendOtp(ResendOtpRequestDto request);
}