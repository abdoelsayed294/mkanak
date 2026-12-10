import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_response_dto.g.dart';

@JsonSerializable()
class SignInResponseDto {
  @JsonKey(name: 'refresh')
  final String refresh;
  @JsonKey(name: 'access')
  final String access;
  SignInResponseDto({required this.access, required this.refresh});
  factory SignInResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SignInResponseDtoFromJson(json);
  Map<String, dynamic> toJson() => _$SignInResponseDtoToJson(this);
}
