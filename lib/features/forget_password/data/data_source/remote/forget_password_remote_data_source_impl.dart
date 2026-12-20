import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/api_service.dart';
import 'package:mkanak/features/forget_password/data/data_source/remote/forget_password_remote_data_source.dart';
import 'package:mkanak/features/forget_password/data/models/forget_password_request_dto.dart';
import 'package:mkanak/features/forget_password/data/models/forget_password_response_dto.dart';

@Injectable(as: ForgetPasswordRemoteDataSource)
class ForgetPasswordRemoteDataSourceImpl implements ForgetPasswordRemoteDataSource {
  ApiService apiService;
  ForgetPasswordRemoteDataSourceImpl({required this.apiService});
  @override
  Future<ForgetPasswordResponseDto> forgetPassword(ForgetPasswordRequestDto request) {
    final response = apiService.forgetPassword(request);
    return response;
  }
}