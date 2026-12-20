import 'package:flutter/material.dart';
import 'package:mkanak/core/helpers/extentions.dart';
import 'package:mkanak/core/routing/routes.dart';
import 'package:mkanak/core/theming/app_style.dart';

class AlreadyHaveAccountText extends StatelessWidget {
  const AlreadyHaveAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamedAndRemoveUntil(Routes.signInScreen);
      },
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: 'Already have an account?',
              style: TextStyles.font12GrayRegular(context),
            ),
            TextSpan(
              text: 'Sign in',
              style: TextStyles.font12PrimaryRegular(context),
            ),
          ],
        ),
      ),
    );
  }
}
