import 'dart:io';

import 'package:flutter/material.dart';

class UmkmImage extends StatelessWidget {
  const UmkmImage({
    super.key,
    required this.imageUrl,
    required this.localImagePath,
    required this.width,
    required this.height,
    this.fit = BoxFit.cover,
    this.placeholderIcon = Icons.storefront_outlined,
  });

  final String imageUrl;
  final String localImagePath;
  final double width;
  final double height;
  final BoxFit fit;
  final IconData placeholderIcon;

  bool get _hasLocalImage => localImagePath.trim().isNotEmpty;
  bool get _hasRemoteImage => imageUrl.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    if (_hasLocalImage) {
      final file = File(localImagePath);
      if (file.existsSync()) {
        return Image.file(
          file,
          width: width,
          height: height,
          fit: fit,
          errorBuilder: (_, __, ___) => _fallback(context),
        );
      }
    }

    if (_hasRemoteImage) {
      return Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _fallback(context),
      );
    }

    return _fallback(context);
  }

  Widget _fallback(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Icon(placeholderIcon),
    );
  }
}
