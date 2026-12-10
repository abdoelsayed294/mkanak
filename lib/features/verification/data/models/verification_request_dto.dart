



import 'package:json_annotation/json_annotation.dart';

part 'verification_request_dto.g.dart';

@JsonSerializable()
class VerificationRequestDto {
  @JsonKey(name: 'email')
  final String email;
  @JsonKey(name: 'code')
  final String code;

  VerificationRequestDto({
    required this.email,
    required this.code,
  });

  factory VerificationRequestDto.fromJson(Map<String, dynamic> json) => _$VerificationRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$VerificationRequestDtoToJson(this);
}