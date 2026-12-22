import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/home/data/models/map_place_model.dart';

class StoreImageBox extends StatelessWidget {
  final MapPlaceModel place;

  const StoreImageBox({required this.place});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88.w,
      height: 88.w,
      decoration: BoxDecoration(
        color: AppColors.mlGreen,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.stroke.withValues(alpha: 0.6)),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              place.categoryIcon,
              size: 36.sp,
              color: AppColors.primary,
            ),
          ),
          Positioned(
            top: 6.h,
            left: 6.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(999.r),
              ),
              child: Text(
                place.categoryName.toUpperCase(),
                style: TextStyles.font11PrimarySemiBold(
                  context,
                ).copyWith(fontSize: 9.sp),
              ),
            ),
          ),
        ],
      ),
    );
  }
}