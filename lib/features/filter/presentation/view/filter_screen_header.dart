import 'package:flutter/material.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/core/widgets/custom_outline_button.dart';
import 'package:mkanak/core/widgets/custom_text_form_field.dart';

class FilterScreenHeader extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomOutlineButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icons.arrow_back_ios_new,
          backGroundColor: AppColors.white,
        ),
        Expanded(
          child: CustomTextFormField(
            prefixIcon: Icon(Icons.search, color: AppColors.primary),
            hintText: "Search supermarkets, groceries, bakeries...",
            hintStyle: TextStyles.font14GrayMid(context),
            borderColor: AppColors.white,
          ),
        ),
      ],
    );
  }
}
