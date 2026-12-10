import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/api_service.dart';
import 'package:mkanak/features/verification/data/data_source/remote/verification_remote_data_source.dart';
import 'package:mkanak/features/verification/data/models/resend_otp_request_dto.dart';
import 'package:mkanak/features/verification/data/models/resend_otp_response_dto.dart';
import 'package:mkanak/features/verification/data/models/verification_request_dto.dart';
import 'package:mkanak/features/verification/data/models/verification_response_dto.dart';

@Injectable(as: VerificationRemoteDataSource)
class VerificationRemoteDataSourceImpl implements VerificationRemoteDataSource {
  final ApiService apiService;
  VerificationRemoteDataSourceImpl(this.apiService);
  @override
  Future<VerificationResponseDto> verifyEmail(VerificationRequestDto request) async {
    final response = await apiService.verifyEmail(request);
    return response;
  }

  @override
  Future<ResendOtpResponseDto> resendOtp(ResendOtpRequestDto request) async {
    final response = await apiService.resendOtp(request);
    return response;
  }

}

