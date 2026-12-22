import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/core/models/service_category_model.dart';
import 'package:mkanak/core/routing/routes.dart';
import 'package:mkanak/features/home/presentation/cubit/map_cubit.dart';
import 'package:mkanak/features/home/presentation/cubit/map_state.dart';
import 'package:mkanak/features/home/presentation/widgets/category_item.dart';
import 'package:mkanak/features/home/presentation/widgets/custom_drawer.dart';
import 'package:mkanak/features/home/presentation/widgets/map.dart';
import 'package:mkanak/features/home/presentation/widgets/search.dart';
import 'package:mkanak/gen/assets.gen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const categories = ServiceCategoryModel.dailyServices;

    return BlocProvider(
      create: (context) => MapCubit()..getLocation(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.only(end: 16.w),
              child: CircleAvatar(
                radius: 24.r,
                backgroundImage: Assets.images.hessein.provider(),
              ),
            ),
          ],
        ),
        drawer: CustomDrawer(),
        body: Column(
          spacing: 10.h,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.all(16.r),
              child: GestureDetector(
                onTap: () => Navigator.pushNamed(context, Routes.filterScreen),
                child: Search(),
              ),
            ),
            SizedBox(
              height: 35.h,
              child: BlocSelector<MapCubit, MapState, String>(
                selector: (state) => state.selectedCategoryId,
                builder: (context, selectedCategoryId) {
                  return ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (context, index) => SizedBox(width: 8.w),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return GestureDetector(
                        onTap: () => context.read<MapCubit>().selectCategory(
                          category.id,
                        ),
                        child: CategoryItem(
                          isSelected: selectedCategoryId == category.id,
                          serviceCategoryModel: category,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            const Expanded(child: MapWidget()),
          ],
        ),
      ),
    );
  }
}
