import 'dart:io';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';

bool isLocalFilePath(String path) {
  return path.startsWith('/');
}

bool isImageUrl(String url) {
  final imageRegex = RegExp(
    r'\.(jpe?g|png|gif|webp|bmp|tiff?)$',
    caseSensitive: false,
  );
  return imageRegex.hasMatch(url);
}

ImageProvider getImage(String? imageUrl, {String? placeholder}) {
  final String imgPlaceholder = placeholder ?? Assets.images.camera.path;

  // Trường hợp 1: Không có URL
  if (imageUrl == null || imageUrl.isEmpty) {
    return AssetImage(imgPlaceholder);
  }

  // Trường hợp 2: URL là một đường dẫn file cục bộ
  if (isLocalFilePath(imageUrl)) {
    if (isImageUrl(imageUrl)) {
      return FileImage(File(imageUrl));
    } else {
      return AssetImage(imgPlaceholder);
    }
  } 
  
  // Trường hợp 3: URL là đường dẫn assets
  else {
    if (isImageUrl(imageUrl)) {
      return AssetImage(imageUrl);
    } else {
      return AssetImage(imgPlaceholder);
    }
  }
}