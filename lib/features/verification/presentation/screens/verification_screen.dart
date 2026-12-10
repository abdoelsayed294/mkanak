import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/helpers/extentions.dart';
import 'package:mkanak/core/helpers/spacing.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/core/widgets/custom_elevated_button.dart';
import 'package:mkanak/features/verification/domain/entities/resend_otp_request_entity.dart';
import 'package:mkanak/features/verification/domain/entities/verification_request_entity.dart';
import 'package:mkanak/features/verification/logic/resend_otp/resend_otp_cubit.dart';
import 'package:mkanak/features/verification/logic/verification/verification_cubit.dart';
import 'package:mkanak/features/verification/presentation/widgets/resend_code_timer.dart';
import 'package:mkanak/features/verification/presentation/widgets/resend_otp_bloc_listener.dart';
import 'package:mkanak/features/verification/presentation/widgets/verification_bloc_listener.dart';
import 'package:mkanak/features/verification/presentation/widgets/verification_code_fields.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<VerificationCubit>();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Enter Verification Code',
          style: TextStyles.font22BlackSemiBold(context),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.lineIcon),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              children: [
                Text(
                  'We have sent a 5-digit verification code',
                  style: TextStyles.font11BlackMidPara(context),
                  textAlign: TextAlign.center,
                ),
                verticalSpace(24.h),
                VerificationCodeFields(
                  onChanged: (code) {
                    cubit.code = code;
                  },
                ),
                verticalSpace(16.h),
                ResendCodeTimer(
                  onResend: () {
                    context.read<ResendOtpCubit>().resendOtp(
                      ResendOtpRequestEntity(email: email),
                    );
                  },
                ),
                verticalSpace(24.h),
                CustomElevatedButton(
                  text: 'Confirm',
                  onPressed: () {
                    validateThenVerify(context);
                  },
                ),
                const ResendOtpBlocListener(),
                const VerificationBlocListener(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateThenVerify(BuildContext context) {
    final cubit = context.read<VerificationCubit>();
    if (cubit.code.length == 5) {
      cubit.verifyEmail(
        VerificationRequestEntity(email: email, code: cubit.code),
      );
    }
  }
}
