import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/helpers/spacing.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/gen/assets.gen.dart';

class CartItem extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 343.w,
      height: 104.h,
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        children: [
          Image(image: AssetImage(Assets.images.oil.keyName)),
          horizontalSpace(12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Crystal Pure Sunflower Oil\n1.6L',
                style: TextStyles.font16BlackMid(context),
              ),
              verticalSpace(2),
              Text(
                'EGP 42.00 each',
                style: TextStyles.font12GrayRegular(context),
              ),
              verticalSpace(10),
              Row(
                children: [
                  Text(
                    'EGP 84.00',
                    style: TextStyles.font16BlackSemiBold(context),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
