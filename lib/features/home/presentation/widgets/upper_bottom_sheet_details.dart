import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/home/data/models/map_place_model.dart';

class UpperBottomSheetDetails extends StatelessWidget {
  final MapPlaceModel place;
  const UpperBottomSheetDetails({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                place.name,
                style: TextStyles.font18BlackBold(context),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: AppColors.lightGreen.withValues(alpha: 0.55),
                borderRadius: BorderRadius.circular(999.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: 13.sp,
                    color: AppColors.secoundry,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'Partner',
                    style: TextStyles.font11BlackSemiBold(context),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        Text(
          '${place.categoryName} • ${place.distanceText} • ${place.address}',
          style: TextStyles.font12GrayRegularPara(context),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 8.h),
        Row(
          children: [
            Container(
              width: 7.w,
              height: 7.w,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 5.w),
            Text(
              place.openUntil,
              style: TextStyles.font11PrimarySemiBold(context),
            ),
            SizedBox(width: 8.w),
            Text(
              '•  ${place.deliveryTime}',
              style: TextStyles.font11GrayRegular(context),
            ),
          ],
        ),
      ],
    );
  }
}
