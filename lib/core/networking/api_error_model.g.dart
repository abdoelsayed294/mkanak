// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiErrorModel _$ApiErrorModelFromJson(Map<String, dynamic> json) =>
    ApiErrorModel(
      detail: ApiErrorModel._readString(json, 'detail') as String?,
      message: ApiErrorModel._readString(json, 'message') as String?,
      nonFieldErrors: (ApiErrorModel._readList(
        json,
        'non_field_errors',
      ) as List<dynamic>?)?.map((e) => e as String).toList(),
      username: (ApiErrorModel._readList(json, 'username') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      email: (ApiErrorModel._readList(json, 'email') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      password: (ApiErrorModel._readList(json, 'password') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      phoneNumber: (ApiErrorModel._readList(
        json,
        'phone_number',
      ) as List<dynamic>?)?.map((e) => e as String).toList(),
    );
