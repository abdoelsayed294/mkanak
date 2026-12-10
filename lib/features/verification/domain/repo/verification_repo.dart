import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/verification/domain/entities/verification_request_entity.dart';
import 'package:mkanak/features/verification/domain/entities/verification_response_entity.dart';

abstract class VerificationRepo {
  Future<Result<VerificationResponseEntity>> verifyEmail(VerificationRequestEntity request);
}