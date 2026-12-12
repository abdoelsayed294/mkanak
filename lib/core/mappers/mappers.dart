import 'package:mkanak/features/auth/data/models/sign_in_request_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_in_response_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_up_request_dto.dart';
import 'package:mkanak/features/auth/data/models/sign_up_response_dto.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_request_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_response_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_request_entity.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_response_entity.dart';
import 'package:mkanak/features/forget_password/data/models/forget_password_request_dto.dart';
import 'package:mkanak/features/forget_password/data/models/forget_password_response_dto.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_request_entity.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_response_entity.dart';
import 'package:mkanak/features/verification/data/models/resend_otp_request_dto.dart';
import 'package:mkanak/features/verification/data/models/resend_otp_response_dto.dart';
import 'package:mkanak/features/verification/data/models/verification_request_dto.dart';
import 'package:mkanak/features/verification/data/models/verification_response_dto.dart';
import 'package:mkanak/features/verification/domain/entities/resend_otp_request_entity.dart';
import 'package:mkanak/features/verification/domain/entities/resend_otp_response_entity.dart';
import 'package:mkanak/features/verification/domain/entities/verification_request_entity.dart';
import 'package:mkanak/features/verification/domain/entities/verification_response_entity.dart';

extension SignUpResponseDtoMapper on SignUpResponseDto {
  SignUpResponseEntity toEntity() =>
      SignUpResponseEntity(message: message ?? '');
}

extension SignInResponseDtoMapper on SignInResponseDto {
  SignInResponseEntity toEntity() =>
      SignInResponseEntity(accessToken: access, refreshToken: refresh);
}

extension SignUpRequestEntityMapper on SignUpRequestEntity {
  SignUpRequestDto toDto() =>
      SignUpRequestDto(username: username, email: email, password: password);
}

extension SignUpRequestDtoMapper on SignUpRequestDto {
  SignUpRequestEntity toEntity() =>
      SignUpRequestEntity(username: username, email: email, password: password);
}

extension SignInRequestDtoMapper on SignInRequestDto {
  SignInRequestEntity toEntity() =>
      SignInRequestEntity(email: email, password: password);
}

extension SignInRequestEntityMapper on SignInRequestEntity {
  SignInRequestDto toDto() =>
      SignInRequestDto(email: email, password: password);
}

extension VerificationResponseDtoMapper on VerificationResponseDto {
  VerificationResponseEntity toEntity() =>
      VerificationResponseEntity(message: message);
}

extension VerificationRequestEntityMapper on VerificationRequestEntity {
  VerificationRequestDto toDto() =>
      VerificationRequestDto(email: email, code: code);
}

extension ResendOtpRequestEntityMapper on ResendOtpRequestEntity {
  ResendOtpRequestDto toDto() => ResendOtpRequestDto(email: email);
}

extension ResendOtpResponseDtoMapper on ResendOtpResponseDto {
  ResendOtpResponseEntity toEntity() =>
      ResendOtpResponseEntity(message: message);
}

extension ForgetPasswordRequestEntityMapper on ForgetPasswordRequestEntity {
  ForgetPasswordRequestDto toDto() => ForgetPasswordRequestDto(email: email);
}

extension ForgetPasswordResponseDtoMapper on ForgetPasswordResponseDto {
  ForgetPasswordResponseEntity toEntity() =>
      ForgetPasswordResponseEntity(message: message);
}
