import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/auth/domain/entities/sign_up_request_entity.dart';
import 'package:mkanak/features/auth/domain/usecases/sign_up_use_case.dart';
import 'package:mkanak/features/auth/logic/sign_up/sign_up_state.dart';

@injectable
class SignUpCubit extends Cubit<SignUpState> {
  final SignUpUseCase signUpUseCase;
  SignUpCubit(this.signUpUseCase) : super(SignUpState.initial());

  final nameController = TextEditingController();
    final passwordController = TextEditingController();
    final emailController = TextEditingController();
    final formKey = GlobalKey<FormState>();


  Future<void> signUp(SignUpRequestEntity request) async {
    emit(const SignUpState.loading());
    final result = await signUpUseCase.execute(request);
    result.when(
      success: (data) {
        emit(SignUpState.success(data));
      },
      failure: (error) {
        emit(SignUpState.error(error));
      },
    );
  }

  @override
  Future<void> close() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
