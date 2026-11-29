import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/filter/data/models/place_model.dart';

class PlaceCard extends StatelessWidget {
  const PlaceCard({super.key, required this.place});

  final PlaceModel place;

  @override
  Widget build(BuildContext context) {
    final statusColor = place.isOpen ? AppColors.primary : AppColors.brightRed;
    final statusBackground = place.isOpen
        ? AppColors.mlGreen
        : AppColors.lightRed;

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.06),
            blurRadius: 16.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Image.network(
              place.imageUrl,
              width: 118.w,
              height: 118.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 118.w,
                height: 118.h,
                color: AppColors.lightBlue,
                alignment: Alignment.center,
                child: Icon(Icons.storefront, color: AppColors.gray, size: 32.r),
              ),
            ),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  place.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.font18BlackSemiBold(context),
                ),
                SizedBox(height: 4.h),
                Text(
                  '${place.category} \u2022 ${place.distance}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.font14GrayMid(context),
                ),
                SizedBox(height: 5.h),
                Row(
                  children: [
                    Icon(Icons.star, color: AppColors.secoundry, size: 18.r),
                    SizedBox(width: 3.w),
                    Text(
                      place.rating.toStringAsFixed(1),
                      style: TextStyles.font14BlackMid(context),
                    ),
                    SizedBox(width: 10.w),
                    Flexible(
                      child: Text(
                        '(${place.reviewsCount} reviews)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles.font14GrayMid(context),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 9.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusBackground,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        place.isOpen ? 'Open' : 'Closed',
                        style: TextStyles.font12BlackMid(context).copyWith(
                          color: statusColor,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        place.closingTime,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyles.font12GrayRegular(context),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
