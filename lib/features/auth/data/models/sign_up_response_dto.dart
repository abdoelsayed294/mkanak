import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_response_dto.g.dart';

@JsonSerializable()
class SignUpResponseDto {
  @JsonKey(name: 'detail')
  final String? message;

  SignUpResponseDto({
    this.message,
  });

  factory SignUpResponseDto.fromJson(Map<String, dynamic> json) => _$SignUpResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpResponseDtoToJson(this);
}