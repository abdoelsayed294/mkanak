import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/models/service_category_model.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/core/theming/app_style.dart';

class CategoryCard extends StatelessWidget {
  final bool isSelected;
  final ServiceCategoryModel serviceCategoryModel;
  const new({
    super.key,
    required this.isSelected,
    required this.serviceCategoryModel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? AppColors.bar : AppColors.white,
        borderRadius: BorderRadiusDirectional.circular(12.r),
      ),
      child: Column(
        spacing: 10.h,
        mainAxisAlignment: .center,
        children: [
          Icon(
            serviceCategoryModel.icon,
            color: isSelected ? AppColors.white : AppColors.bar,
          ),
          Text(
            serviceCategoryModel.nameEn,
            style: isSelected
                ? TextStyles.font12WhiteSemiBold(context)
                : TextStyles.font12BlackMid(context),
          ),
        ],
      ),
    );
  }
}
