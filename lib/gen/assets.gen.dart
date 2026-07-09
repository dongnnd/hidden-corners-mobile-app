// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsBrandingGen {
  const $AssetsBrandingGen();

  /// File path: assets/branding/demo_badge.txt
  String get demoBadge => 'assets/branding/demo_badge.txt';

  /// List of all assets
  List<String> get values => [demoBadge];
}

class $AssetsHomeGen {
  const $AssetsHomeGen();

  /// File path: assets/home/avatar.jpg
  AssetGenImage get avatar => const AssetGenImage('assets/home/avatar.jpg');

  /// File path: assets/home/continue_playing.jpg
  AssetGenImage get continuePlaying =>
      const AssetGenImage('assets/home/continue_playing.jpg');

  /// File path: assets/home/featured_paris.jpg
  AssetGenImage get featuredParis =>
      const AssetGenImage('assets/home/featured_paris.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [avatar, continuePlaying, featuredParis];
}

class $AssetsOnboardingGen {
  const $AssetsOnboardingGen();

  /// Directory path: assets/onboarding/illustrations
  $AssetsOnboardingIllustrationsGen get illustrations =>
      const $AssetsOnboardingIllustrationsGen();
}

class $AssetsOnboardingIllustrationsGen {
  const $AssetsOnboardingIllustrationsGen();

  /// File path: assets/onboarding/illustrations/collect_postcard.jpg
  AssetGenImage get collectPostcard => const AssetGenImage(
    'assets/onboarding/illustrations/collect_postcard.jpg',
  );

  /// File path: assets/onboarding/illustrations/collect_teacup.png
  AssetGenImage get collectTeacup =>
      const AssetGenImage('assets/onboarding/illustrations/collect_teacup.png');

  /// File path: assets/onboarding/illustrations/explore_scene.jpg
  AssetGenImage get exploreScene =>
      const AssetGenImage('assets/onboarding/illustrations/explore_scene.jpg');

  /// File path: assets/onboarding/illustrations/modes_split.jpg
  AssetGenImage get modesSplit =>
      const AssetGenImage('assets/onboarding/illustrations/modes_split.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [
    collectPostcard,
    collectTeacup,
    exploreScene,
    modesSplit,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsBrandingGen branding = $AssetsBrandingGen();
  static const $AssetsHomeGen home = $AssetsHomeGen();
  static const $AssetsOnboardingGen onboarding = $AssetsOnboardingGen();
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
