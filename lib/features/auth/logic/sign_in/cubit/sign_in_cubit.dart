import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/Failure.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/auth/data/data_source/local/auth_local_data_source.dart';
import 'package:mkanak/features/auth/domain/entities/sign_in_request_entity.dart';
import 'package:mkanak/features/auth/domain/usecases/sign_in_use_case.dart';

part 'sign_in_state.dart';
part 'sign_in_cubit.freezed.dart';

@Injectable()
class SignInCubit extends Cubit<SignInState> {
  final SignInUseCase signInUseCase;
  final AuthLocalDataSource authLocalDataSource;

  SignInCubit({required this.signInUseCase, required this.authLocalDataSource})
    : super(SignInState.initial());

  final passwordController = TextEditingController();
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Future<void> signIn(SignInRequestEntity request) async {
    if (state.maybeWhen(loading: () => true, orElse: () => false)) {
      return;
    }

    emit(const SignInState.loading());

    final result = await signInUseCase.execute(request);

    result.when(
      success: (response) {
        emit(SignInState.success(response));
      },
      failure: (error) {
        emit(SignInState.error(error));
      },
    );
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
