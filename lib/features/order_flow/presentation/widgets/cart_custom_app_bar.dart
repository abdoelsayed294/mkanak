import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';

class CartCustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CartCustomAppBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.bg,
      actionsPadding: EdgeInsets.symmetric(horizontal: 16.w),
      title: const Text('Cart'),
      centerTitle: true,
      titleTextStyle: TextStyles.font20BlackMid(context),
      automaticallyImplyLeading: false,
      leading: Padding(
        padding: EdgeInsets.only(left: 12.w),
        child: Align(
          child: InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(20.r),
            child: Container(
              alignment: Alignment.center,
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(100.r),
              ),
              child: Center(
                child: Transform.translate(
                  offset: Offset(2.w, 0),
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: AppColors.black,
                    size: 18.sp,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
