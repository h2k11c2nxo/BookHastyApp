import 'dart:io';
import 'package:advance/core/extensions/string_extensions.dart';
import 'package:advance/core/styles/app_colors.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppImage extends StatefulWidget {
  const AppImage(
    this.image, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.color,
    this.borderRadius = BorderRadius.zero,
    this.errorImage,
    this.inPackage = false,
    this.errorWidget,
    this.errorIconSize = const Size(32, 32),
    this.imagePicker,
    this.border,
  });

  final String image;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Color? color;
  final BorderRadius borderRadius;
  final String? errorImage;
  final Widget? errorWidget;
  final bool inPackage;
  final Size errorIconSize;
  final String? imagePicker;
  final BoxBorder? border;

  @override
  State<AppImage> createState() => _AppImageState();
}

class _AppImageState extends State<AppImage> {
  bool get _isSvg => widget.image.split('.').last == 'svg';

  bool get _isNetWork => widget.image.isNetworkUri;

  Widget get _image {
    if (widget.imagePicker.isNotNullOrEmpty) {
      return Image.file(
        File(widget.imagePicker!),
        width: widget.width,
        height: widget.height,
        fit: widget.fit,
        filterQuality: FilterQuality.high,
        color: widget.color,
        errorBuilder: (context, obj, error) => _error,
      );
    }
    if (_isNetWork) {
      return CachedNetworkImage(
        width: widget.width,
        height: widget.height,
        fit: widget.fit,
        filterQuality: FilterQuality.high,
        color: widget.color,
        imageUrl: widget.image,
        placeholder: (context, url) => _placeholder,
        errorWidget: (context, url, error) => _error,
      );
    }
    if (_isSvg) {
      return SvgPicture.asset(
        widget.image,
        width: widget.width,
        height: widget.height,
        fit: widget.fit,
        colorFilter: widget.color != null
            ? ColorFilter.mode(widget.color!, BlendMode.srcIn)
            : null,
        placeholderBuilder: (context) => _placeholder,
      );
    }
    return Image.asset(
      widget.image,
      width: widget.width,
      height: widget.height,
      fit: widget.fit,
      color: widget.color,
      errorBuilder: (context, obj, error) => _error,
      filterQuality: FilterQuality.high,
    );
  }

  Widget get _placeholder {
    return Skeletonizer(
      child: Container(
        width: widget.width,
        height: widget.height,
        color: AppColors.bgSecondary,
      ),
    );
  }

  Widget get _error {
    return Container(
      width: widget.width,
      height: widget.height,
      color: AppColors.bgSecondary,
      alignment: Alignment.center,
      child:
          widget.errorWidget ??
          Image.asset(
            widget.errorImage ?? '',
            width: widget.errorIconSize.width,
            height: widget.errorIconSize.height,
            fit: widget.fit,
            color: widget.color,
            filterQuality: FilterQuality.high,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: widget.border,
        borderRadius: widget.borderRadius,
      ),
      child: ClipRRect(
        borderRadius: widget.borderRadius,
        clipBehavior: Clip.hardEdge,
        child: _image,
      ),
    );
  }
}
