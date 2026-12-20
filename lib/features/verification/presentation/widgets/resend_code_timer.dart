
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/verification/logic/resend_otp/resend_otp_cubit.dart';

class ResendCodeTimer extends StatelessWidget {
  const ResendCodeTimer({
    super.key,
    required this.onResend,
  });

  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ResendOtpCubit>();

    return ValueListenableBuilder<bool>(
      valueListenable: cubit.isResending,
      builder: (context, isResending, _) {
        if (isResending) {
          return const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              SizedBox(width: 8),
              Text('Sending code...'),
            ],
          );
        }

        return ValueListenableBuilder<int>(
          valueListenable: cubit.remainingSeconds,
          builder: (context, remaining, _) {
            if (remaining <= 0) {
              return InkWell(
                onTap: onResend,
                child: Text(
                  'Resend Code',
                  style: TextStyles.font12PrimaryRegular(context),
                ),
              );
            }

            return RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Send Code again in ',
                    style: TextStyles.font12BlackRegular(context),
                  ),
                  TextSpan(
                    text: '00:${remaining.toString().padLeft(2, '0')}',
                    style: TextStyles.font12GrayRegular(context),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
