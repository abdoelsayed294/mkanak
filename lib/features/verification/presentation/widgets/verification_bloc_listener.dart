import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mkanak/core/helpers/extentions.dart';
import 'package:mkanak/core/routing/routes.dart';
import 'package:mkanak/core/widgets/dialog_utils.dart';
import 'package:mkanak/features/verification/logic/verification/verification_cubit.dart';
import 'package:mkanak/features/verification/logic/verification/verification_state.dart';

class VerificationBlocListener extends StatelessWidget {
  const VerificationBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerificationCubit, VerificationState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) {
        state.whenOrNull(
          loading: () {
            DialogUtils.showLoading(context: context);
          },
          success: (verificationResponse) {
            DialogUtils.hideLoading(context);
            DialogUtils.showMessage(
              context: context,
              type: DialogType.success,
              title: 'Success',
              message: verificationResponse.message,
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