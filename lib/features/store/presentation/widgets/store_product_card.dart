import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/store/data/models/store_product_model.dart';

class StoreProductCard extends StatelessWidget {
  final StoreProductModel product;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onAddToCart;

  const StoreProductCard({
    super.key,
    required this.product,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = product.isOutOfStock;

    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product image placeholder
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: isDisabled ? AppColors.newColor : product.tintColor,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      product.icon,
                      size: 46.sp,
                      color: isDisabled
                          ? AppColors.gray.withValues(alpha: 0.5)
                          : AppColors.primary.withValues(alpha: 0.85),
                    ),
                  ),
                  if (isDisabled)
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(999.r),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.black.withValues(alpha: 0.08),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Text(
                          'Out of Stock',
                          style: TextStyles.font11BlackSemiBold(context),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            product.name,
            style: isDisabled
                ? TextStyles.font12GraySemiBold(context)
                : TextStyles.font12BlackSemiBold(context),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4.h),
          Text(
            product.subtitle,
            style: TextStyles.font11GrayRegular(context),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Text(
                'EGP ${product.price.toStringAsFixed(2)}',
                style: isDisabled
                    ? TextStyles.font14GraySemiBold(context)
                    : TextStyles.font14PrimarySemiBold(context),
              ),
              if (product.oldPrice != null) ...[
                SizedBox(width: 6.w),
                Text(
                  product.oldPrice!.toStringAsFixed(2),
                  style: TextStyles.font11GrayRegular(context).copyWith(
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 8.h),
          // Quantity stepper
          Container(
            height: 30.h,
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _StepperIconButton(
                  icon: Icons.remove_rounded,
                  enabled: !isDisabled && quantity > 1,
                  onTap: onDecrement,
                ),
                Text(
                  '$quantity',
                  style: TextStyles.font12BlackSemiBold(context),
                ),
                _StepperIconButton(
                  icon: Icons.add_rounded,
                  enabled: !isDisabled,
                  onTap: onIncrement,
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          SizedBox(
            width: double.infinity,
            height: 34.h,
            child: ElevatedButton(
              onPressed: isDisabled ? null : onAddToCart,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                disabledBackgroundColor: AppColors.newColor,
                foregroundColor: AppColors.white,
                disabledForegroundColor: AppColors.gray,
                elevation: 0,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Text(
                isDisabled ? 'Unavailable' : 'Add to Cart',
                style: isDisabled
                    ? TextStyles.font12GraySemiBold(context)
                    : TextStyles.font12WhiteSemiBold(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepperIconButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _StepperIconButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
        child: Icon(
          icon,
          size: 16.sp,
          color: enabled ? AppColors.primary : AppColors.gray,
        ),
      ),
    );
  }
}
