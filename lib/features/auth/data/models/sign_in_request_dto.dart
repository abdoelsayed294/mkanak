import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_request_dto.g.dart';

@JsonSerializable()
class SignInRequestDto {
  @JsonKey(name: 'email')
  final String email;
  @JsonKey(name: 'password')
  final String password;
  SignInRequestDto({required this.email, required this.password});
  factory SignInRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SignInRequestDtoFromJson(json);
  Map<String, dynamic> toJson() => _$SignInRequestDtoToJson(this);
}
