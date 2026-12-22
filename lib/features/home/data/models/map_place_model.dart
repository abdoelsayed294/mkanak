import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mkanak/core/models/service_category_model.dart';

class MapPlaceModel {
  final String id;
  final String name;
  final String categoryId;
  final LatLng position;
  final bool isPartner;
  final double? rating;
  final int reviewsCount;
  final String address;
  final String distanceText;
  final String openUntil;
  final String deliveryTime;

  const MapPlaceModel({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.position,
    this.isPartner = false,
    this.rating,
    this.reviewsCount = 0,
    required this.address,
    required this.distanceText,
    required this.openUntil,
    required this.deliveryTime,
  });

  ServiceCategoryModel get category {
    return ServiceCategoryModel.dailyServices.firstWhere(
      (item) => item.id == categoryId,
      orElse: () => ServiceCategoryModel.dailyServices.first,
    );
  }

  IconData get categoryIcon => category.icon;

  String get categoryName => category.nameEn;

  MapPlaceModel copyWith({
    String? id,
    String? name,
    String? categoryId,
    LatLng? position,
    bool? isPartner,
    double? rating,
    int? reviewsCount,
    String? address,
    String? distanceText,
    String? openUntil,
    String? deliveryTime,
  }) {
    return MapPlaceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      position: position ?? this.position,
      isPartner: isPartner ?? this.isPartner,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      address: address ?? this.address,
      distanceText: distanceText ?? this.distanceText,
      openUntil: openUntil ?? this.openUntil,
      deliveryTime: deliveryTime ?? this.deliveryTime,
    );
  }

  /// Generates dummy places around [center] so markers are always visible
  /// around the user's current map location until WebSocket data is wired.
  static List<MapPlaceModel> dummyPlacesAround(LatLng center) {
    return [
      MapPlaceModel(
        id: 'place_1',
        name: 'Metro Market',
        categoryId: 'markets',
        position: LatLng(center.latitude + 0.0022, center.longitude - 0.0005),
        isPartner: true,
        rating: 4.8,
        reviewsCount: 340,
        address: '18 Gezira St, Zamalek',
        distanceText: '450m',
        openUntil: 'Open until 12:00 AM',
        deliveryTime: '25-35 min',
      ),
      MapPlaceModel(
        id: 'place_2',
        name: 'Gourmet Egypt',
        categoryId: 'restaurants',
        position: LatLng(center.latitude + 0.0046, center.longitude + 0.0038),
        isPartner: true,
        rating: 4.7,
        reviewsCount: 210,
        address: '12 Brazil St, Zamalek',
        distanceText: '650m',
        openUntil: 'Open until 11:30 PM',
        deliveryTime: '20-30 min',
      ),
      MapPlaceModel(
        id: 'place_3',
        name: 'Seoudi Market',
        categoryId: 'groceries',
        position: LatLng(center.latitude - 0.0028, center.longitude - 0.0042),
        isPartner: true,
        rating: 4.6,
        reviewsCount: 185,
        address: '26th July Corridor, Zamalek',
        distanceText: '520m',
        openUntil: 'Open until 1:00 AM',
        deliveryTime: '20-35 min',
      ),
      MapPlaceModel(
        id: 'place_4',
        name: 'Al-Ahram Baqal',
        categoryId: 'groceries',
        position: LatLng(center.latitude + 0.0052, center.longitude - 0.0026),
        isPartner: false,
        rating: 4.2,
        reviewsCount: 64,
        address: '8 Brazil St, Zamalek',
        distanceText: '700m',
        openUntil: 'Open until 11:00 PM',
        deliveryTime: '30-40 min',
      ),
      MapPlaceModel(
        id: 'place_5',
        name: 'Abu Auf Roastery',
        categoryId: 'cafes',
        position: LatLng(center.latitude - 0.0040, center.longitude + 0.0028),
        isPartner: false,
        rating: 4.5,
        reviewsCount: 120,
        address: 'Gezira South, Zamalek',
        distanceText: '580m',
        openUntil: 'Open until 10:30 PM',
        deliveryTime: '15-25 min',
      ),
      MapPlaceModel(
        id: 'place_6',
        name: 'TBS Bakery',
        categoryId: 'bakeries',
        position: LatLng(center.latitude + 0.0012, center.longitude + 0.0052),
        isPartner: true,
        rating: 4.9,
        reviewsCount: 410,
        address: '15 Hassan Sabry St, Zamalek',
        distanceText: '610m',
        openUntil: 'Open until 12:00 AM',
        deliveryTime: '15-25 min',
      ),
      MapPlaceModel(
        id: 'place_7',
        name: 'El Ezaby Pharmacy',
        categoryId: 'pharmacies',
        position: LatLng(center.latitude - 0.0015, center.longitude + 0.0018),
        isPartner: true,
        rating: 4.8,
        reviewsCount: 295,
        address: '22 Ismail Mohamed St, Zamalek',
        distanceText: '320m',
        openUntil: 'Open 24 hours',
        deliveryTime: '15-20 min',
      ),
    ];
  }
}
