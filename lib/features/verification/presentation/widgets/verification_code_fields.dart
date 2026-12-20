import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerificationCodeFields extends StatelessWidget {
  const VerificationCodeFields({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  static const int _length = 5;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cellWidth = 52.w;
        final spacing =
            (constraints.maxWidth - cellWidth * _length) / (_length - 1);

        return MaterialPinField(
          length: _length,
          onChanged: onChanged,
          theme: MaterialPinTheme(
            shape: MaterialPinShape.outlined,
            cellSize: Size(cellWidth, 52.h),
            spacing: spacing,
            borderRadius: BorderRadius.circular(14.r),
            borderWidth: 1,
            focusedBorderWidth: 1,
            fillColor: AppColors.bg,
            borderColor: AppColors.stroke,
            filledBorderColor: AppColors.stroke,
            focusedBorderColor: AppColors.primary,
            focusedFillColor: AppColors.bg,
            cursorColor: AppColors.primary,
          ),
        );
      },
    );
  }
}
