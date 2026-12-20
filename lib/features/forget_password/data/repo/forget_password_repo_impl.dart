import 'package:injectable/injectable.dart';
import 'package:mkanak/core/mappers/mappers.dart';
import 'package:mkanak/core/networking/api_error_handler.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/forget_password/data/data_source/remote/forget_password_remote_data_source.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_request_entity.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_response_entity.dart';
import 'package:mkanak/features/forget_password/domain/repo/forget_password_repo.dart';

@Injectable(as: ForgetPasswordRepo)
class ForgetPasswordRepoImpl implements ForgetPasswordRepo {
  ForgetPasswordRemoteDataSource remoteDataSource;
  ForgetPasswordRepoImpl({required this.remoteDataSource});

  @override
  Future<Result<ForgetPasswordResponseEntity>> forgetPassword(ForgetPasswordRequestEntity request) async {
    try {
      final response = await remoteDataSource.forgetPassword(request.toDto());
      return Result.success(response.toEntity());
    } catch (e) {
      return Result.failure(ApiErrorHandler.handle(e));
    }
  }
}