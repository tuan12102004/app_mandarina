// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $LibGen {
  const $LibGen();

  /// Directory path: lib/config
  $LibConfigGen get config => const $LibConfigGen();
}

class $AssetsFontsGen {
  const $AssetsFontsGen();

  /// File path: assets/fonts/GreatVibes-Regular.ttf
  String get greatVibesRegular => 'assets/fonts/GreatVibes-Regular.ttf';

  /// File path: assets/fonts/Inter_18pt-Bold.ttf
  String get inter18ptBold => 'assets/fonts/Inter_18pt-Bold.ttf';

  /// File path: assets/fonts/Inter_18pt-Light.ttf
  String get inter18ptLight => 'assets/fonts/Inter_18pt-Light.ttf';

  /// File path: assets/fonts/Inter_18pt-Medium.ttf
  String get inter18ptMedium => 'assets/fonts/Inter_18pt-Medium.ttf';

  /// File path: assets/fonts/Inter_18pt-Regular.ttf
  String get inter18ptRegular => 'assets/fonts/Inter_18pt-Regular.ttf';

  /// File path: assets/fonts/Inter_18pt-SemiBold.ttf
  String get inter18ptSemiBold => 'assets/fonts/Inter_18pt-SemiBold.ttf';

  /// List of all assets
  List<String> get values => [
        greatVibesRegular,
        inter18ptBold,
        inter18ptLight,
        inter18ptMedium,
        inter18ptRegular,
        inter18ptSemiBold
      ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/base_map.png
  AssetGenImage get baseMap =>
      const AssetGenImage('assets/images/base_map.png');

  /// File path: assets/images/camera.png
  AssetGenImage get camera => const AssetGenImage('assets/images/camera.png');

  /// File path: assets/images/change_email.png
  AssetGenImage get changeEmail =>
      const AssetGenImage('assets/images/change_email.png');

  /// File path: assets/images/circle_img.png
  AssetGenImage get circleImg =>
      const AssetGenImage('assets/images/circle_img.png');

  /// File path: assets/images/clipper_auth.svg
  String get clipperAuth => 'assets/images/clipper_auth.svg';

  /// File path: assets/images/clipper_profile.svg
  String get clipperProfile => 'assets/images/clipper_profile.svg';

  /// File path: assets/images/default_avatar.jpg
  AssetGenImage get defaultAvatar =>
      const AssetGenImage('assets/images/default_avatar.jpg');

  /// File path: assets/images/detail_img.png
  AssetGenImage get detailImg =>
      const AssetGenImage('assets/images/detail_img.png');

  /// Directory path: assets/images/home
  $AssetsImagesHomeGen get home => const $AssetsImagesHomeGen();

  /// File path: assets/images/icon_logo.png
  AssetGenImage get iconLogo =>
      const AssetGenImage('assets/images/icon_logo.png');

  /// File path: assets/images/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/images/logo.png');

  /// File path: assets/images/mandarina.png
  AssetGenImage get mandarina =>
      const AssetGenImage('assets/images/mandarina.png');

  /// Directory path: assets/images/notification
  $AssetsImagesNotificationGen get notification =>
      const $AssetsImagesNotificationGen();

  /// File path: assets/images/pinyin.jpg
  AssetGenImage get pinyin => const AssetGenImage('assets/images/pinyin.jpg');

  /// File path: assets/images/splash_logo.png
  AssetGenImage get splashLogo =>
      const AssetGenImage('assets/images/splash_logo.png');

  /// List of all assets
  List<dynamic> get values => [
        baseMap,
        camera,
        changeEmail,
        circleImg,
        clipperAuth,
        clipperProfile,
        defaultAvatar,
        detailImg,
        iconLogo,
        logo,
        mandarina,
        pinyin,
        splashLogo
      ];
}

class $AssetsRiveAnimationsGen {
  const $AssetsRiveAnimationsGen();

  /// File path: assets/rive_animations/loading_progress_bar.riv
  String get loadingProgressBar =>
      'assets/rive_animations/loading_progress_bar.riv';

  /// File path: assets/rive_animations/multi_loading_state.riv
  String get multiLoadingState =>
      'assets/rive_animations/multi_loading_state.riv';

  /// File path: assets/rive_animations/search.riv
  String get search => 'assets/rive_animations/search.riv';

  /// File path: assets/rive_animations/simple_loading.riv
  String get simpleLoading => 'assets/rive_animations/simple_loading.riv';

  /// List of all assets
  List<String> get values =>
      [loadingProgressBar, multiLoadingState, search, simpleLoading];
}

class $LibConfigGen {
  const $LibConfigGen();

  /// Directory path: lib/config/env
  $LibConfigEnvGen get env => const $LibConfigEnvGen();
}

class $AssetsImagesHomeGen {
  const $AssetsImagesHomeGen();

  /// File path: assets/images/home/image.png
  AssetGenImage get image =>
      const AssetGenImage('assets/images/home/image.png');

  /// List of all assets
  List<AssetGenImage> get values => [image];
}

class $AssetsImagesNotificationGen {
  const $AssetsImagesNotificationGen();

  /// File path: assets/images/notification/noti.svg
  String get noti => 'assets/images/notification/noti.svg';

  /// List of all assets
  List<String> get values => [noti];
}

class $LibConfigEnvGen {
  const $LibConfigEnvGen();

  /// File path: lib/config/env/.env
  String get aEnv => 'lib/config/env/.env';

  /// List of all assets
  List<String> get values => [aEnv];
}

class Assets {
  const Assets._();

  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsRiveAnimationsGen riveAnimations =
      $AssetsRiveAnimationsGen();
  static const $LibGen lib = $LibGen();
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

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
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
