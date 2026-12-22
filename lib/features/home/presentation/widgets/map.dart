import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mkanak/features/home/data/models/map_place_model.dart';
import 'package:mkanak/features/home/logic/map_marker_helper.dart';
import 'package:mkanak/features/home/presentation/cubit/map_cubit.dart';
import 'package:mkanak/features/home/presentation/cubit/map_state.dart';
import 'package:mkanak/features/home/presentation/view/partner_store_bottom_sheet.dart';
import 'package:mkanak/features/home/presentation/widgets/place_preview_card.dart';

const _mapStyle = '''[
  {"elementType":"geometry","stylers":[{"color":"#f2f3ff"}]},
  {"elementType":"labels.text.fill","stylers":[{"color":"#6d7a72"}]},
  {"elementType":"labels.text.stroke","stylers":[{"color":"#f2f3ff"}]},
  {"featureType":"administrative","elementType":"geometry.stroke","stylers":[{"color":"#e0e4fa"}]},
  {"featureType":"administrative.land_parcel","stylers":[{"visibility":"off"}]},
  {"featureType":"landscape.man_made","elementType":"geometry","stylers":[{"color":"#eef0ff"}]},
  {"featureType":"poi","stylers":[{"visibility":"off"}]},
  {"featureType":"poi.park","stylers":[{"visibility":"on"}]},
  {"featureType":"poi.park","elementType":"geometry","stylers":[{"color":"#e6f3ed"}]},
  {"featureType":"poi.park","elementType":"labels","stylers":[{"visibility":"off"}]},
  {"featureType":"road","elementType":"geometry","stylers":[{"color":"#ffffff"}]},
  {"featureType":"road","elementType":"geometry.stroke","stylers":[{"color":"#e6e9fa"}]},
  {"featureType":"road","elementType":"labels.icon","stylers":[{"visibility":"off"}]},
  {"featureType":"road.highway","elementType":"geometry","stylers":[{"color":"#ffffff"}]},
  {"featureType":"road.highway","elementType":"geometry.stroke","stylers":[{"color":"#dfe4fa"}]},
  {"featureType":"road.arterial","elementType":"geometry","stylers":[{"color":"#ffffff"}]},
  {"featureType":"transit","stylers":[{"visibility":"off"}]},
  {"featureType":"water","elementType":"geometry","stylers":[{"color":"#d6e0ff"}]},
  {"featureType":"water","elementType":"labels.text.fill","stylers":[{"color":"#8a98b8"}]}
]''';

class MapWidget extends StatefulWidget {
  const MapWidget({super.key});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  BitmapDescriptor? _locationIcon;
  final Map<String, BitmapDescriptor> _placeMarkerIcons = {};
  bool _isGeneratingMarkers = false;

  @override
  void initState() {
    super.initState();
    _loadLocationIcon();
  }

  Future<void> _loadLocationIcon() async {
    final icon = await MapMarkerHelper.buildLocationIcon();
    if (icon == null || !mounted) return;
    setState(() {
      _locationIcon = icon;
    });
  }

  Future<void> _ensurePlaceMarkers(
    List<MapPlaceModel> places,
    String? selectedPlaceId,
  ) async {
    if (_isGeneratingMarkers) return;

    final missing = <({MapPlaceModel place, bool isSelected, String key})>[];
    for (final place in places) {
      final isSelected = place.id == selectedPlaceId;
      final key = MapMarkerHelper.markerKey(place, isSelected);
      if (!_placeMarkerIcons.containsKey(key)) {
        missing.add((place: place, isSelected: isSelected, key: key));
      }
    }
    if (missing.isEmpty) return;

    _isGeneratingMarkers = true;
    try {
      final generated = <String, BitmapDescriptor>{};
      for (final item in missing) {
        generated[item.key] = await MapMarkerHelper.buildCategoryMarkerIcon(
          item.place,
          isSelected: item.isSelected,
        );
      }
      if (!mounted) return;
      setState(() {
        _placeMarkerIcons.addAll(generated);
      });
    } finally {
      _isGeneratingMarkers = false;
    }
  }

  Future<void> _onPlaceTap(BuildContext context, MapPlaceModel place) async {
    final mapCubit = context.read<MapCubit>();
    mapCubit.selectPlace(place);

    if (!place.isPartner) return;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => PartnerStoreBottomSheet(place: place),
    );

    if (mounted) {
      mapCubit.selectPlace(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _ensurePlaceMarkers(state.filteredPlaces, state.selectedPlace?.id);
          }
        });

        final selectedPlace = state.selectedPlace;

        return Stack(
          children: [
            GoogleMap(
              mapType: MapType.normal,
              style: _mapStyle,
              myLocationEnabled: false,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: false,
              initialCameraPosition: state.cameraPosition,
              markers: MapMarkerHelper.buildMarkers(
                currentLocation: state.currentLocation,
                locationIcon: _locationIcon,
                places: state.filteredPlaces,
                selectedPlaceId: selectedPlace?.id,
                placeMarkerIcons: _placeMarkerIcons,
                onPlaceTap: (place) => _onPlaceTap(context, place),
              ),
              onTap: (_) => context.read<MapCubit>().selectPlace(null),
              onMapCreated: (controller) {
                context.read<MapCubit>().setMapController(controller);
              },
            ),
            if (selectedPlace != null && !selectedPlace.isPartner)
              Positioned(
                left: 16.w,
                right: 16.w,
                bottom: 16.h,
                child: PlacePreviewCard(
                  place: selectedPlace,
                  onClose: () => context.read<MapCubit>().selectPlace(null),
                ),
              ),
          ],
        );
      },
    );
  }
}
