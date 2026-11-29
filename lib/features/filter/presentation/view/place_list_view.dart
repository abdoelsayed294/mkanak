import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mkanak/features/filter/data/models/place_model.dart';
import 'package:mkanak/features/filter/presentation/widgets/place_card.dart';

class PlaceListView extends StatelessWidget {
  const PlaceListView({super.key, required this.places});

  final List<PlaceModel> places;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.only(bottom: 16.h),
      itemCount: places.length,
      separatorBuilder: (context, index) => SizedBox(height: 12.h),
      itemBuilder: (context, index) => PlaceCard(place: places[index]),
    );
  }
}
