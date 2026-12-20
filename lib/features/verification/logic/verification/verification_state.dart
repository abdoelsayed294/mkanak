import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mkanak/core/networking/Failure.dart';

part 'verification_state.freezed.dart';

@freezed
abstract class VerificationState<T> with _$VerificationState<T> {
  const factory VerificationState.initial() = _Initial;
  const factory VerificationState.loading() = Loading;
  const factory VerificationState.success(T data) = Success<T>;
  const factory VerificationState.error(Failure failure) = Error;
  
}
