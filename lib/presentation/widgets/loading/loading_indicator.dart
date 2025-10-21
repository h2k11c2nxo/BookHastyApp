import 'package:advance/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadingIndicatorWidget extends StatelessWidget {
  final Color color;

  const LoadingIndicatorWidget({super.key, this.color = AppColors.bgBase});

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.threeArchedCircle(
      color: AppColors.textActivePrimary,
      size: 50,
    );
  }
}
