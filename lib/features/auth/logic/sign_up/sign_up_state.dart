import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mkanak/core/networking/Failure.dart';

part 'sign_up_state.freezed.dart';

@freezed
abstract class SignUpState<T> with _$SignUpState<T> {
  const factory SignUpState.initial() = _Initial;
  const factory SignUpState.loading() = Loading;
  const factory SignUpState.success(T data) = Success<T>;
  const factory SignUpState.error(Failure failure) = Error;
  
}
