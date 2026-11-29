import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/models/service_category_model.dart';
import 'package:mkanak/features/filter/presentation/widgets/category_card.dart';

class ServiceGridview extends StatelessWidget {
  const ServiceGridview({
    super.key,
    required this.selectedCategoryId,
    required this.onCategorySelected,
  });

  final String selectedCategoryId;
  final ValueChanged<ServiceCategoryModel> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    final categories = ServiceCategoryModel.dailyServices;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 0.95,
      ),
      itemBuilder: (context, index) => GestureDetector(
        onTap: () => onCategorySelected(categories[index]),
        child: CategoryCard(
          isSelected: selectedCategoryId == categories[index].id,
          serviceCategoryModel: categories[index],
        ),
      ),
    );
  }
}
