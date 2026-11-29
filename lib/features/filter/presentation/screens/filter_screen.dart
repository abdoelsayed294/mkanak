import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/models/service_category_model.dart';
import 'package:mkanak/core/theming/app_style.dart';
import 'package:mkanak/features/filter/data/models/place_model.dart';
import 'package:mkanak/features/filter/presentation/view/place_list_view.dart';
import 'package:mkanak/features/filter/presentation/view/service_gridview.dart';
import 'package:mkanak/features/filter/presentation/view/filter_screen_header.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String selectedCategoryId = 'all';

  List<PlaceModel> get places => PlaceModel.dummyPlaces
      .where(
        (place) =>
            selectedCategoryId == 'all' ||
            place.categoryId == selectedCategoryId,
      )
      .toList();

  ServiceCategoryModel get selectedCategory =>
      ServiceCategoryModel.dailyServices.firstWhere(
        (category) => category.id == selectedCategoryId,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.only(left: 16.w, right: 16.w, top: 16.h),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 16.h,
            children: [
              FilterScreenHeader(),
              ServiceGridview(
                selectedCategoryId: selectedCategoryId,
                onCategorySelected: (category) {
                  setState(() => selectedCategoryId = category.id);
                },
              ),
              Text(
                selectedCategoryId == 'all'
                    ? 'Places near you'
                    : '${selectedCategory.nameEn} near you',
                style: TextStyles.font16BlackMid(context),
              ),
              Text(
                "${places.length} places found",
                style: TextStyles.font12GrayRegular(context),
              ),
              Expanded(child: PlaceListView(places: places)),
            ],
          ),
        ),
      ),
    );
  }
}
