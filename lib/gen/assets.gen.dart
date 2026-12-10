// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/hessein.png
  AssetGenImage get hessein => const AssetGenImage('assets/images/hessein.png');

  /// File path: assets/images/mkanak.png
  AssetGenImage get mkanak => const AssetGenImage('assets/images/mkanak.png');

  /// File path: assets/images/oil.png
  AssetGenImage get oil => const AssetGenImage('assets/images/oil.png');

  /// File path: assets/images/onboarding_image1.png
  AssetGenImage get onboardingImage1 =>
      const AssetGenImage('assets/images/onboarding_image1.png');

  /// File path: assets/images/onboarding_image2.png
  AssetGenImage get onboardingImage2 =>
      const AssetGenImage('assets/images/onboarding_image2.png');

  /// File path: assets/images/onboarding_image3.png
  AssetGenImage get onboardingImage3 =>
      const AssetGenImage('assets/images/onboarding_image3.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    hessein,
    mkanak,
    oil,
    onboardingImage1,
    onboardingImage2,
    onboardingImage3,
  ];
}

class $AssetsSvgsGen {
  const $AssetsSvgsGen();

  /// File path: assets/svgs/cash.svg
  String get cash => 'assets/svgs/cash.svg';

  /// File path: assets/svgs/delivery.svg
  String get delivery => 'assets/svgs/delivery.svg';

  /// File path: assets/svgs/drawer.svg
  String get drawer => 'assets/svgs/drawer.svg';

  /// File path: assets/svgs/google.svg
  String get google => 'assets/svgs/google.svg';

  /// File path: assets/svgs/help.svg
  String get help => 'assets/svgs/help.svg';

  /// File path: assets/svgs/history.svg
  String get history => 'assets/svgs/history.svg';

  /// File path: assets/svgs/home.svg
  String get home => 'assets/svgs/home.svg';

  /// File path: assets/svgs/home_service.svg
  String get homeService => 'assets/svgs/home_service.svg';

  /// File path: assets/svgs/logout.svg
  String get logout => 'assets/svgs/logout.svg';

  /// File path: assets/svgs/market.svg
  String get market => 'assets/svgs/market.svg';

  /// File path: assets/svgs/mkanak.svg
  String get mkanak => 'assets/svgs/mkanak.svg';

  /// File path: assets/svgs/notification.svg
  String get notification => 'assets/svgs/notification.svg';

  /// File path: assets/svgs/phone.svg
  String get phone => 'assets/svgs/phone.svg';

  /// File path: assets/svgs/setting.svg
  String get setting => 'assets/svgs/setting.svg';

  /// File path: assets/svgs/verified.svg
  String get verified => 'assets/svgs/verified.svg';

  /// List of all assets
  List<String> get values => [
    cash,
    delivery,
    drawer,
    google,
    help,
    history,
    home,
    homeService,
    logout,
    market,
    mkanak,
    notification,
    phone,
    setting,
    verified,
  ];
}

abstract final class Assets {
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsSvgsGen svgs = $AssetsSvgsGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
