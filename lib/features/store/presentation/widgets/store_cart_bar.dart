import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';

class StoreCartBar extends StatelessWidget {
  final int itemCount;
  final double totalPrice;
  final String storeName;
  final VoidCallback onViewCartTap;

  const StoreCartBar({
    super.key,
    required this.itemCount,
    required this.totalPrice,
    required this.storeName,
    required this.onViewCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(18.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.28),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 40.w,
                  height: 40.w,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.shopping_basket_outlined,
                    color: AppColors.white,
                    size: 20.sp,
                  ),
                ),
                Positioned(
                  top: -5.h,
                  right: -5.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.secoundry,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '$itemCount',
                      style: TextStyles.font11BlackSemiBold(
                        context,
                      ).copyWith(fontSize: 10.sp),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'EGP ${totalPrice.toStringAsFixed(2)}',
                    style: TextStyles.font16WhiteSemiBold(context),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    storeName,
                    style: TextStyles.font11WhiteRegular(context).copyWith(
                      color: AppColors.white.withValues(alpha: 0.85),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            ElevatedButton(
              onPressed: onViewCartTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.primary,
                elevation: 0,
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View Cart',
                    style: TextStyles.font12PrimarySemiBold(context),
                  ),
                  SizedBox(width: 4.w),
                  Icon(Icons.arrow_forward_rounded, size: 16.sp),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
