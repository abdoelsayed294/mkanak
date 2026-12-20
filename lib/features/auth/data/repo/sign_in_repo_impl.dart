import 'package:injectable/injectable.dart';
import 'package:mkanak/core/mappers/mappers.dart';
import 'package:mkanak/core/networking/api_error_handler.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/auth/data/data_source/local/auth_local_data_source.dart';
import 'package:mkanak/features/auth/data/data_source/remote/sign_in_remote_data_source.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_request_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_response_entity.dart';
import 'package:mkanak/features/auth/domain/repo/sign_in_repo.dart';

@Injectable(as: SignInRepo)
class SignInRepoImpl implements SignInRepo {
  final SignInRemoteDataSource signInRemoteDataSource;
  final AuthLocalDataSource authLocalDataSource;
  SignInRepoImpl({
    required this.signInRemoteDataSource,
    required this.authLocalDataSource,
  });
  @override
  Future<Result<SignInResponseEntity>> signIn(
    SignInRequestEntity request,
  ) async {
    try {
      final result = await signInRemoteDataSource.signIn(request.toDto());
      final response = result.toEntity();
      await authLocalDataSource.saveTokens(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
      return Result.success(result.toEntity());
    } catch (e) {
      return Result.failure(ApiErrorHandler.handle(e));
    }
  }
}
