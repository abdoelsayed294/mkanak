import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/home/data/models/map_place_model.dart';

class PlacePreviewCard extends StatelessWidget {
  final MapPlaceModel place;
  final VoidCallback onClose;

  const PlacePreviewCard({
    super.key,
    required this.place,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.10),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48.w,
            height: 48.w,
            decoration: BoxDecoration(
              color: place.isPartner
                  ? AppColors.primary.withValues(alpha: 0.10)
                  : AppColors.lightLavender,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              place.categoryIcon,
              color: place.isPartner ? AppColors.primary : AppColors.black,
              size: 24.sp,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        place.name,
                        style: TextStyles.font16BlackSemiBold(context),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (place.isPartner) ...[
                      SizedBox(width: 6.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.lightGreen.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(999.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star_rounded,
                              size: 12.sp,
                              color: AppColors.secoundry,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              'Partner',
                              style: TextStyles.font11BlackSemiBold(context),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: 4.h),
                Text(
                  '${place.categoryName} • ${place.distanceText} • ${place.address}',
                  style: TextStyles.font12GrayRegular(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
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
            ),
          ),
          GestureDetector(
            onTap: onClose,
            child: Icon(
              Icons.close_rounded,
              size: 18.sp,
              color: AppColors.gray,
            ),
          ),
        ],
      ),
    );
  }
}
