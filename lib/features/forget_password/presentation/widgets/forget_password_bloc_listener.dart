import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mkanak/core/helpers/extentions.dart';
import 'package:mkanak/core/routing/routes.dart';
import 'package:mkanak/core/widgets/dialog_utils.dart';
import 'package:mkanak/features/forget_password/logic/forget_password/forget_password_cubit.dart';
import 'package:mkanak/features/forget_password/logic/forget_password/forget_password_state.dart';

class ForgetPasswordBlocListener extends StatelessWidget {
  const ForgetPasswordBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordCubit, ForgetPasswordState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            DialogUtils.showLoading(context: context);
          },
          success: (forgetPasswordResponse) {
            DialogUtils.hideLoading(context);
            DialogUtils.showMessage(
              context: context,
              type: DialogType.success,
              title: 'Success',
              message: forgetPasswordResponse.message,
              posAction: () =>
                  context.pushReplacementNamed(Routes.signInScreen),
            );
          },
          error: (failure) {
            DialogUtils.hideLoading(context);
            DialogUtils.showFailure(
              context: context,
              failure: failure,
              title: 'Something went wrong',
            );
          },
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
