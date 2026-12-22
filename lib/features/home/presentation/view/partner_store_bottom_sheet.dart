import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/routing/routes.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/home/data/models/map_place_model.dart';
import 'package:mkanak/features/home/presentation/widgets/state_column.dart';
import 'package:mkanak/features/home/presentation/widgets/store_image_box.dart';
import 'package:mkanak/features/home/presentation/widgets/upper_bottom_sheet_details.dart';

class PartnerStoreBottomSheet extends StatelessWidget {
  final MapPlaceModel place;

  const PartnerStoreBottomSheet({
    super.key,
    required this.place,
  });

  String get _buttonLabel => switch (place.categoryId) {
    'markets' => 'View Market & Order',
    'groceries' => 'View Grocery & Order',
    'bakeries' => 'View Bakery & Order',
    'restaurants' => 'View Restaurant & Order',
    'cafes' => 'View Café & Order',
    'pharmacies' => 'View Pharmacy & Order',
    _ => 'View Store & Order',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 42.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.lightLavender,
              borderRadius: BorderRadius.circular(999.r),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StoreImageBox(place: place),
              SizedBox(width: 14.w),
              Expanded(
                child: UpperBottomSheetDetails(place: place),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                Expanded(
                  child: StatColumn(
                    top: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          (place.rating ?? 4.8).toStringAsFixed(1),
                          style: TextStyles.font14BlackSemiBold(context),
                        ),
                        SizedBox(width: 3.w),
                        Icon(
                          Icons.star_rounded,
                          size: 16.sp,
                          color: AppColors.secoundry,
                        ),
                      ],
                    ),
                    label: '${place.reviewsCount}+ reviews',
                  ),
                ),
                Expanded(
                  child: StatColumn(
                    top: Icon(
                      Icons.rate_review_outlined,
                      size: 20.sp,
                      color: AppColors.black,
                    ),
                    label: 'Review',
                  ),
                ),
                Expanded(
                  child: StatColumn(
                    top: Icon(
                      Icons.redo_rounded,
                      size: 20.sp,
                      color: AppColors.black,
                    ),
                    label: 'Direction',
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: ElevatedButton(
              onPressed: () {
                if(place.categoryId=='markets'){
                  Navigator.pushNamed(context, Routes.storeScreen);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 20.sp),
                  SizedBox(width: 10.w),
                  Text(
                    _buttonLabel,
                    style: TextStyles.font16WhiteSemiBold(context),
                  ),
                  SizedBox(width: 10.w),
                  Icon(Icons.arrow_forward_rounded, size: 18.sp),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}