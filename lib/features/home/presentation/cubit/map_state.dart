import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mkanak/features/home/data/models/map_place_model.dart';

enum MapStatus {
  initial,
  loading,
  success,
  error,
}

class MapState {
  final MapStatus status;
  final String locationMessage;
  final CameraPosition cameraPosition;
  final LatLng? currentLocation;
  final List<MapPlaceModel> places;
  final String selectedCategoryId;
  final MapPlaceModel? selectedPlace;

  const MapState({
    this.status = MapStatus.initial,
    this.locationMessage = '',
    this.cameraPosition = const CameraPosition(
      target: LatLng(30.0609, 31.2197),
      zoom: 14.8,
    ),
    this.currentLocation,
    this.places = const [],
    this.selectedCategoryId = 'all',
    this.selectedPlace,
  });

  List<MapPlaceModel> get filteredPlaces {
    if (selectedCategoryId == 'all') return places;
    return places
        .where((place) => place.categoryId == selectedCategoryId)
        .toList();
  }

  MapState copyWith({
    MapStatus? status,
    String? locationMessage,
    CameraPosition? cameraPosition,
    LatLng? currentLocation,
    List<MapPlaceModel>? places,
    String? selectedCategoryId,
    MapPlaceModel? selectedPlace,
    bool clearSelectedPlace = false,
  }) {
    return MapState(
      status: status ?? this.status,
      locationMessage: locationMessage ?? this.locationMessage,
      cameraPosition: cameraPosition ?? this.cameraPosition,
      currentLocation: currentLocation ?? this.currentLocation,
      places: places ?? this.places,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      selectedPlace:
          clearSelectedPlace ? null : (selectedPlace ?? this.selectedPlace),
    );
  }
}
