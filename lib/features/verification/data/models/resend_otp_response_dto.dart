
import 'package:json_annotation/json_annotation.dart';

part 'resend_otp_response_dto.g.dart';

@JsonSerializable()
class ResendOtpResponseDto {
  @JsonKey(name: 'detail')
  final String message;

  ResendOtpResponseDto({
    required this.message,
  });

  factory ResendOtpResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ResendOtpResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ResendOtpResponseDtoToJson(this);
}
