// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verification_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerificationRequestDto _$VerificationRequestDtoFromJson(
  Map<String, dynamic> json,
) => VerificationRequestDto(
  email: json['email'] as String,
  code: json['code'] as String,
);

Map<String, dynamic> _$VerificationRequestDtoToJson(
  VerificationRequestDto instance,
) => <String, dynamic>{'email': instance.email, 'code': instance.code};
