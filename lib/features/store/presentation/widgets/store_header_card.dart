import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/core/widgets/circle_action_button.dart';
import 'package:mkanak/features/store/presentation/widgets/info_chip.dart';

class StoreHeaderCard extends StatelessWidget {
  final VoidCallback onBackTap;
  final VoidCallback onShareTap;

  const StoreHeaderCard({
    super.key,
    required this.onBackTap,
    required this.onShareTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Top Store Banner
        Container(
          height: 190.h,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF006948),
                Color(0xFF2A8267),
                Color(0xFF559B85),
              ],
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: Icon(
                  Icons.storefront_rounded,
                  size: 72.sp,
                  color: AppColors.white.withValues(alpha: 0.16),
                ),
              ),
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleActionButton(
                        icon: Icons.arrow_back_ios_new_rounded,
                        onTap: onBackTap,
                        backColor: AppColors.white,
                      ),
                      CircleActionButton(
                        icon: Icons.share_outlined,
                        onTap: onShareTap,
                        backColor: AppColors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Overlapping Store Info Card
        Container(
          margin: EdgeInsets.fromLTRB(16.w, 124.h, 16.w, 0),
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.08),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 56.w,
                    height: 56.w,
                    decoration: BoxDecoration(
                      color: AppColors.mlGreen,
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(
                        color: AppColors.stroke.withValues(alpha: 0.7),
                      ),
                    ),
                    child: Icon(
                      Icons.local_grocery_store_rounded,
                      color: AppColors.primary,
                      size: 28.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Metro Market',
                                style: TextStyles.font18BlackBold(context),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.lightBroown.withValues(
                                  alpha: 0.65,
                                ),
                                borderRadius: BorderRadius.circular(999.r),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 14.w,
                                    height: 14.w,
                                    decoration: const BoxDecoration(
                                      color: AppColors.secoundry,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.star_rounded,
                                      size: 10.sp,
                                      color: AppColors.white,
                                    ),
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    'PARTNER',
                                    style: TextStyles.font11BlackSemiBold(
                                      context,
                                    ).copyWith(
                                      fontSize: 10.sp,
                                      color: AppColors.brown,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          'Zamalek Branch • Gourmet Groceries',
                          style: TextStyles.font12GrayRegular(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              Row(
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: 16.sp,
                    color: AppColors.secoundry,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '4.8',
                    style: TextStyles.font12BlackSemiBold(context),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '(420)',
                    style: TextStyles.font12GrayRegular(context),
                  ),
                  SizedBox(width: 12.w),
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
                    'Open',
                    style: TextStyles.font12PrimarySemiBold(context),
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    'until 12:00 AM',
                    style: TextStyles.font12GrayRegular(context),
                  ),
                ],
              ),
              SizedBox(height: 6.h),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 15.sp,
                    color: AppColors.gray,
                  ),
                  SizedBox(width: 4.w),
                  Text(
                    '450m • 26 July St',
                    style: TextStyles.font12GrayRegular(context),
                  ),
                ],
              ),
              SizedBox(height: 14.h),
              Row(
                children: [
                  Expanded(
                    child: InfoChip(
                      iconBoxColor: AppColors.lightGreen.withValues(alpha: 0.6),
                      iconColor: AppColors.primary,
                      icon: Icons.bolt_rounded,
                      title: '25–35 mins',
                      subtitle: 'Delivery: EGP 15',
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: InfoChip(
                      iconBoxColor: AppColors.bBlue.withValues(alpha: 0.7),
                      iconColor: AppColors.black,
                      icon: Icons.payments_outlined,
                      title: 'Cash & Cards',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
