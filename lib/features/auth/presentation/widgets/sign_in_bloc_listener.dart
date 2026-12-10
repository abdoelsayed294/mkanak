import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mkanak/core/helpers/extentions.dart';
import 'package:mkanak/core/routing/routes.dart';
import 'package:mkanak/core/widgets/dialog_utils.dart';
import 'package:mkanak/features/auth/logic/sign_in/cubit/sign_in_cubit.dart';

class SignInBlocListener extends StatelessWidget {
  const SignInBlocListener({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInCubit, SignInState>(
      listenWhen: (previous, current) =>
          current is Loading || current is Success || current is Error,
      listener: (context, state) async {
        await state.whenOrNull(
          loading: () {
            DialogUtils.showLoading(context: context);
          },
          success: (signInResponse) async {
            DialogUtils.hideLoading(context);

            if (!context.mounted) return;

            context.pushReplacementNamed(
              Routes.homeScreen,
              arguments: context
                  .read<SignInCubit>()
                  .emailController
                  .text
                  .trim(),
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
