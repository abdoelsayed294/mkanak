import 'package:injectable/injectable.dart';
import 'package:mkanak/core/mappers/mappers.dart';
import 'package:mkanak/core/networking/api_error_handler.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/auth/data/data_source/remote/sign_up_remote_data_source.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_request_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_response_entity.dart';
import 'package:mkanak/features/auth/domain/repo/sign_up_repo.dart';

@Injectable(as: SignUpRepo)
class SignUpRepoImpl implements SignUpRepo {
  final SignUpRemoteDataSource signUpRemoteDataSource;
  SignUpRepoImpl(this.signUpRemoteDataSource);
  @override
  Future<Result<SignUpResponseEntity>> signUp(
    SignUpRequestEntity request,
  ) async {
      try {
        final result = await signUpRemoteDataSource.signUp(request.toDto());
        return Result.success(result.toEntity());
      }catch (e) {
        return Result.failure(ApiErrorHandler.handle(e));
      }
    
  }
}
