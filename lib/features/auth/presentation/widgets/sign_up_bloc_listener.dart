import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mkanak/core/helpers/extentions.dart';
import 'package:mkanak/core/routing/routes.dart';
import 'package:mkanak/core/widgets/dialog_utils.dart';
import 'package:mkanak/features/auth/logic/sign_up/sign_up_cubit.dart';
import 'package:mkanak/features/auth/logic/sign_up/sign_up_state.dart';

class SignUpBlocListener extends StatelessWidget {
  const SignUpBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            DialogUtils.showLoading(context: context);
          },
          success: (signUpResponse) {
            DialogUtils.hideLoading(context);
            DialogUtils.showMessage(
              context: context,
              type: DialogType.success,
              title: 'Success',
              message: signUpResponse.message,
              posAction: () => context.pushReplacementNamed(
                Routes.verificationScreen,
                arguments: context
                    .read<SignUpCubit>()
                    .emailController
                    .text
                    .trim(),
              ),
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
