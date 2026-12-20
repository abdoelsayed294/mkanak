part of 'sign_in_cubit.dart';

@freezed
abstract class SignInState<T> with _$SignInState<T> {
  const factory SignInState.initial() = _Initial;
  const factory SignInState.loading() = Loading;
  const factory SignInState.success(T data) = Success<T>;
  const factory SignInState.error(Failure failure) = Error;
}
