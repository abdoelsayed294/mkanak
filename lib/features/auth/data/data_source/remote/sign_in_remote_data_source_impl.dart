import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/api_service.dart';
import 'package:mkanak/features/auth/data/data_source/remote/sign_in_remote_data_source.dart';
import 'package:mkanak/features/auth/data/models/sign_in_request_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_in_response_dto.dart';

@Injectable(as: SignInRemoteDataSource)
class SignInRemoteDataSourceImpl implements SignInRemoteDataSource {
  final ApiService apiService;
  SignInRemoteDataSourceImpl({required this.apiService});

  @override
  Future<SignInResponseDto> signIn(SignInRequestDto request) async {
    final response = await apiService.login(request);
    return response;
  }
}
