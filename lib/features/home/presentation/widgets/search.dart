import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';

class Search extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
                height: 56.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: AppColors.white),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: AppColors.primary),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        "Search supermarkets, groceries, bakeries...",
                        style: TextStyles.font14GrayMid(context),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
  }
}