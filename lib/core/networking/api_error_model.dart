import 'package:json_annotation/json_annotation.dart';

part 'api_error_model.g.dart';

@JsonSerializable(createToJson: false)
class ApiErrorModel {
  @JsonKey(readValue: _readString)
  final String? detail;

  @JsonKey(readValue: _readString)
  final String? message;

  @JsonKey(name: 'non_field_errors', readValue: _readList)
  final List<String>? nonFieldErrors;

  @JsonKey(readValue: _readList)
  final List<String>? username;

  @JsonKey(readValue: _readList)
  final List<String>? email;

  @JsonKey(readValue: _readList)
  final List<String>? password;

  @JsonKey(name: 'phone_number', readValue: _readList)
  final List<String>? phoneNumber;

  ApiErrorModel({
    this.detail,
    this.message,
    this.nonFieldErrors,
    this.username,
    this.email,
    this.password,
    this.phoneNumber,
  });

  factory ApiErrorModel.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorModelFromJson(json);

  Map<String, List<String>> get fieldErrors => {
        if (username?.isNotEmpty ?? false) 'username': username!,
        if (email?.isNotEmpty ?? false) 'email': email!,
        if (password?.isNotEmpty ?? false) 'password': password!,
        if (phoneNumber?.isNotEmpty ?? false) 'phone_number': phoneNumber!,
      };

  String? get firstMessage =>
      detail ??
      message ??
      nonFieldErrors?.firstOrNull ??
      fieldErrors.values.firstOrNull?.firstOrNull;

  static Object? _readString(Map map, String key) {
    final v = map[key];
    return v is String ? v : null;
  }

  static Object? _readList(Map map, String key) {
    final v = map[key];
    if (v is String) return [v];
    if (v is List) return v.whereType<String>().toList();
    return null;
  }
}