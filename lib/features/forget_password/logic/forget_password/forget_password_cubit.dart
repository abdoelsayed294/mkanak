import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mkanak/core/networking/result.dart';
import 'package:mkanak/features/forget_password/domain/entities/forget_password_request_entity.dart';
import 'package:mkanak/features/forget_password/domain/use_cases/forget_password_use_case.dart';
import 'package:mkanak/features/forget_password/logic/forget_password/forget_password_state.dart';

@injectable
class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordUseCase forgetPasswordUseCase;
  ForgetPasswordCubit(this.forgetPasswordUseCase)
    : super(ForgetPasswordState.initial());

  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Future<void> forgetPassword(ForgetPasswordRequestEntity request) async {

    

    
    emit(ForgetPasswordState.loading());
    final result = await forgetPasswordUseCase.execute(request);
    result.when(
      success: (data) {
        emit(ForgetPasswordState.success(data));
      },
      failure: (error) {
        emit(ForgetPasswordState.error(error));
      },
    );
  }
}
