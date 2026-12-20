import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/api_service.dart';
import 'package:mkanak/features/auth/data/data_source/remote/sign_up_remote_data_source.dart';
import 'package:mkanak/features/auth/data/models/sign_up_request_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_up_response_dto.dart';

@Injectable(as: SignUpRemoteDataSource)
class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {
  final ApiService apiService;
  SignUpRemoteDataSourceImpl(this.apiService);
  @override
  Future<SignUpResponseDto> signUp(SignUpRequestDto request) async {
    
      final response = await apiService.signUp(request);
      return response;
    
  }
}