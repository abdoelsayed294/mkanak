import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_style.dart';
class StatColumn extends StatelessWidget {
  final Widget top;
  final String label;

  const StatColumn({
    required this.top,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        top,
        SizedBox(height: 6.h),
        Text(
          label,
          style: TextStyles.font12GrayRegular(context),
        ),
      ],
    );
  }
}