import 'package:dio/dio.dart';
import 'package:mkanak/core/networking/api_constants.dart';
import 'package:mkanak/features/auth/data/models/sign_in_request_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_in_response_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_up_request_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_up_response_dto.dart';
import 'package:mkanak/features/forget_password/data/models/forget_password_request_dto.dart';
import 'package:mkanak/features/forget_password/data/models/forget_password_response_dto.dart';
import 'package:mkanak/features/verification/data/models/resend_otp_request_dto.dart';
import 'package:mkanak/features/verification/data/models/resend_otp_response_dto.dart';
import 'package:mkanak/features/verification/data/models/verification_request_dto.dart';
import 'package:mkanak/features/verification/data/models/verification_response_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @POST(ApiConstants.register)
  Future<SignUpResponseDto> signUp(@Body() SignUpRequestDto body);
  
  @POST(ApiConstants.login)
  Future<SignInResponseDto> login(@Body() SignInRequestDto body);

   @POST(ApiConstants.verify)
   Future<VerificationResponseDto> verifyEmail(@Body() VerificationRequestDto body);

   @POST(ApiConstants.resendOtp)
   Future<ResendOtpResponseDto> resendOtp(@Body() ResendOtpRequestDto body);
   
   @POST(ApiConstants.forgetPassword)
   Future<ForgetPasswordResponseDto> forgetPassword(@Body() ForgetPasswordRequestDto body);
}
