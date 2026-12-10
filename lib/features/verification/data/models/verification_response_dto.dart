

import 'package:json_annotation/json_annotation.dart';


part 'verification_response_dto.g.dart';

@JsonSerializable()
class VerificationResponseDto {
  @JsonKey(name: 'detail')
  final String message;

  VerificationResponseDto({
    required this.message,
  });

  factory VerificationResponseDto.fromJson(Map<String, dynamic> json) => _$VerificationResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$VerificationResponseDtoToJson(this);
}
