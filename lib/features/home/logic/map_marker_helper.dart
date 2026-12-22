import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mkanak/core/theming/app_color.dart';
import 'package:mkanak/features/home/data/models/map_place_model.dart';

class MapMarkerHelper {
  MapMarkerHelper._();

  static String markerKey(MapPlaceModel place, bool isSelected) =>
      '${place.id}_${place.categoryId}_${place.isPartner}_$isSelected';

  /// Matches the Figma user location indicator: soft green halo, solid green
  /// circle, and crisp white center dot.
  static Future<BitmapDescriptor?> buildLocationIcon() async {
    const size = 96.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    const center = Offset(size / 2, size / 2);

    canvas.drawCircle(
      center,
      38,
      Paint()..color = AppColors.primary.withValues(alpha: 0.20),
    );
    canvas.drawCircle(
      center,
      18,
      Paint()..color = AppColors.primary,
    );
    canvas.drawCircle(
      center,
      7,
      Paint()..color = AppColors.white,
    );

    final picture = recorder.endRecording();
    final image = await picture.toImage(size.toInt(), size.toInt());
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    picture.dispose();
    if (data == null) return null;

    return BitmapDescriptor.bytes(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      imagePixelRatio: 3,
    );
  }

  /// Draws a Figma-style category pin with a floating name pill above it.
  static Future<BitmapDescriptor> buildCategoryMarkerIcon(
    MapPlaceModel place, {
    required bool isSelected,
  }) async {
    const scale = 3.0;
    const pillHeight = 26.0 * scale;
    const pillGap = 6.0 * scale;
    final pinRadius = (isSelected ? 22.0 : 19.0) * scale;
    const pointerHeight = 8.0 * scale;

    final labelPainter = TextPainter(
      textDirection: TextDirection.ltr,
      maxLines: 1,
      text: TextSpan(
        text: place.name,
        style: TextStyle(
          fontSize: 11.5 * scale,
          fontWeight: FontWeight.w600,
          color: place.isPartner ? AppColors.primary : AppColors.darkGreen,
        ),
      ),
    )..layout();

    TextPainter? ratingPainter;
    if (place.isPartner && isSelected && place.rating != null) {
      ratingPainter = TextPainter(
        textDirection: TextDirection.ltr,
        maxLines: 1,
        text: TextSpan(
          text: ' ${place.rating!.toStringAsFixed(1)}★',
          style: TextStyle(
            fontSize: 10.5 * scale,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
      )..layout();
    }

    const badgeIconSize = 12.0 * scale;
    const badgeGap = 5.0 * scale;
    const horizontalPad = 10.0 * scale;
    final pillContentWidth =
        badgeIconSize +
        badgeGap +
        labelPainter.width +
        (ratingPainter?.width ?? 0);
    final pillWidth = pillContentWidth + horizontalPad * 2;

    final canvasWidth =
        (pillWidth > pinRadius * 2.8 ? pillWidth : pinRadius * 2.8) +
        16.0 * scale;
    final canvasHeight =
        pillHeight + pillGap + pinRadius * 2 + pointerHeight + 16.0 * scale;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final centerX = canvasWidth / 2;

    // 1. Floating label pill
    final pillRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(centerX, 6.0 * scale + pillHeight / 2),
        width: pillWidth,
        height: pillHeight,
      ),
      const Radius.circular(pillHeight / 2),
    );
    canvas.drawRRect(
      pillRect.shift(const Offset(0, 2.0 * scale)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.14)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0 * scale),
    );
    canvas.drawRRect(
      pillRect,
      Paint()
        ..color = place.isPartner
            ? AppColors.white
            : AppColors.lightLavender.withValues(alpha: 0.96),
    );

    final pillIconCenter = Offset(
      pillRect.left + horizontalPad + badgeIconSize / 2,
      pillRect.center.dy,
    );
    if (place.isPartner) {
      canvas.drawCircle(
        pillIconCenter,
        badgeIconSize / 2,
        Paint()..color = AppColors.secoundry,
      );
      _paintIcon(
        canvas,
        Icons.star_rounded,
        size: 8.5 * scale,
        color: AppColors.white,
        center: pillIconCenter,
      );
    } else {
      _paintIcon(
        canvas,
        Icons.info_outline_rounded,
        size: badgeIconSize,
        color: AppColors.gray,
        center: pillIconCenter,
      );
    }

    final textStartX = pillRect.left + horizontalPad + badgeIconSize + badgeGap;
    labelPainter.paint(
      canvas,
      Offset(textStartX, pillRect.center.dy - labelPainter.height / 2),
    );
    if (ratingPainter != null) {
      ratingPainter.paint(
        canvas,
        Offset(
          textStartX + labelPainter.width,
          pillRect.center.dy - ratingPainter.height / 2,
        ),
      );
    }

    // 2. Pin teardrop (united circle + bottom pointer so there is no inner gap)
    final pinCenterY = pillRect.bottom + pillGap + pinRadius;
    final pinCenter = Offset(centerX, pinCenterY);
    final tipY = pinCenterY + pinRadius + pointerHeight;

    final circlePath = Path()
      ..addOval(Rect.fromCircle(center: pinCenter, radius: pinRadius));
    final pointerPath = Path()
      ..moveTo(centerX - pinRadius * 0.45, pinCenterY + pinRadius * 0.65)
      ..lineTo(centerX, tipY)
      ..lineTo(centerX + pinRadius * 0.45, pinCenterY + pinRadius * 0.65)
      ..close();
    final pinPath = Path.combine(PathOperation.union, circlePath, pointerPath);

    canvas.drawPath(
      pinPath.shift(const Offset(0, 2.5 * scale)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.20)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.5 * scale),
    );

    if (isSelected && place.isPartner) {
      canvas.drawCircle(
        pinCenter,
        pinRadius + 3.5 * scale,
        Paint()..color = AppColors.white.withValues(alpha: 0.90),
      );
    }

    canvas.drawPath(
      pinPath,
      Paint()
        ..color = place.isPartner ? AppColors.primary : AppColors.lightLavender,
    );

    if (!place.isPartner) {
      canvas.drawPath(
        pinPath,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5 * scale
          ..color = AppColors.stroke,
      );
    }

    // 3. Category icon inside pin
    _paintIcon(
      canvas,
      place.categoryIcon,
      size: (isSelected ? 20.0 : 17.5) * scale,
      color: place.isPartner ? AppColors.white : AppColors.black,
      center: pinCenter,
    );

    // 4. Partner orange star badge on top-right of pin
    if (place.isPartner) {
      final starCenter = Offset(
        pinCenter.dx + pinRadius * 0.72,
        pinCenter.dy - pinRadius * 0.72,
      );
      canvas.drawCircle(
        starCenter,
        7.5 * scale,
        Paint()..color = AppColors.secoundry,
      );
      _paintIcon(
        canvas,
        Icons.star_rounded,
        size: 9.5 * scale,
        color: AppColors.black,
        center: starCenter,
      );
    }

    final picture = recorder.endRecording();
    final image = await picture.toImage(
      canvasWidth.ceil(),
      canvasHeight.ceil(),
    );
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    picture.dispose();

    return BitmapDescriptor.bytes(
      data!.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      imagePixelRatio: scale,
    );
  }

  static Set<Marker> buildMarkers({
    required LatLng? currentLocation,
    required BitmapDescriptor? locationIcon,
    required List<MapPlaceModel> places,
    required String? selectedPlaceId,
    required Map<String, BitmapDescriptor> placeMarkerIcons,
    required void Function(MapPlaceModel place) onPlaceTap,
  }) {
    final markers = <Marker>{};

    if (currentLocation != null && locationIcon != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('my-location'),
          position: currentLocation,
          icon: locationIcon,
          anchor: const Offset(0.5, 0.5),
          zIndexInt: 1,
        ),
      );
    }

    for (final place in places) {
      final isSelected = selectedPlaceId == place.id;
      final icon = placeMarkerIcons[markerKey(place, isSelected)];
      if (icon == null) continue;

      markers.add(
        Marker(
          markerId: MarkerId(place.id),
          position: place.position,
          icon: icon,
          anchor: const Offset(0.5, 0.96),
          zIndexInt: isSelected ? 3 : 2,
          onTap: () => onPlaceTap(place),
        ),
      );
    }

    return markers;
  }

  static void _paintIcon(
    Canvas canvas,
    IconData icon, {
    required double size,
    required Color color,
    required Offset center,
  }) {
    final painter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: size,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: color,
        ),
      ),
    )..layout();

    painter.paint(
      canvas,
      Offset(center.dx - painter.width / 2, center.dy - painter.height / 2),
    );
  }
}
