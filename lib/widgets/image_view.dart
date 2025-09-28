import 'package:code_test/extensions/string_extensions.dart';
import 'package:flutter/material.dart';

class ImageView extends StatelessWidget {
  final double? width;
  final double? height;
  final double? borderRadius;
  final String? imageUrl;
  final bool isNetwork;
  final Function? onTap;
  final BoxFit boxFit;

  /// Constructor for asset images
  const ImageView.asset({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.onTap,
    this.borderRadius,
    this.boxFit = BoxFit.cover,
  }) : isNetwork = false;

  /// Constructor for network images
  const ImageView.network({
    super.key,
    this.width,
    this.height,
    required this.imageUrl,
    this.onTap,
    this.borderRadius,
    this.boxFit = BoxFit.cover,
  }) : isNetwork = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: imageUrl.isNullOrEmpty
          ? const ErrorIcon()
          : ClipRRect(
              borderRadius: BorderRadius.circular(
                borderRadius ?? 0,
              ),
              child: isNetwork
                  ? GestureDetector(
                      onTap: () => onTap?.call(),
                      child: Image.network(
                        imageUrl ?? "",
                        fit: boxFit,
                        errorBuilder: (context, object, stackTrace) =>
                            const ErrorIcon(),
                      ),
                    )
                  : GestureDetector(
                      onTap: () => onTap?.call(),
                      child: Image.asset(
                        imageUrl ?? "",
                        fit: boxFit,
                        errorBuilder: (context, object, stackTrace) =>
                            const ErrorIcon(),
                      ),
                    ),
            ),
    );
  }
}

/// Error placeholder widget
class ErrorIcon extends StatelessWidget {
  const ErrorIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Icon(
        Icons.broken_image,
        color: Colors.red,
      ),
    );
  }
}
