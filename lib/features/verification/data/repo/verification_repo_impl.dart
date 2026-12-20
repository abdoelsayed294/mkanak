import 'package:injectable/injectable.dart';
import 'package:mkanak/core/mappers/mappers.dart';
import 'package:mkanak/core/networking/api_error_handler.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/verification/data/data_source/remote/verification_remote_data_source.dart';
import 'package:mkanak/features/verification/domain/entities/resend_otp_request_entity.dart';
import 'package:mkanak/features/verification/domain/entities/resend_otp_response_entity.dart';
import 'package:mkanak/features/verification/domain/entities/verification_request_entity.dart';
import 'package:mkanak/features/verification/domain/entities/verification_response_entity.dart';
import 'package:mkanak/features/verification/domain/repo/verification_repo.dart';

@Injectable(as: VerificationRepo)
class VerificationRepoImpl implements VerificationRepo {
  final VerificationRemoteDataSource dataSource;
  VerificationRepoImpl(this.dataSource);

  @override
  Future<Result<VerificationResponseEntity>> verifyEmail(VerificationRequestEntity request) async {
    try {
      final response = await dataSource.verifyEmail(request.toDto());
      return Result.success(response.toEntity());
    } catch (e) {
      return Result.failure(ApiErrorHandler.handle(e));
    }
  }

  @override
  Future<Result<ResendOtpResponseEntity>> resendOtp(ResendOtpRequestEntity request) async {
    try {
      final response = await dataSource.resendOtp(request.toDto());
      return Result.success(response.toEntity());
    } catch (e) {
      return Result.failure(ApiErrorHandler.handle(e));
    }
  }

}