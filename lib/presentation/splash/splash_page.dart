import 'package:advance/core/styles/app_colors.dart';
import 'package:advance/core/styles/app_text_styles.dart';
import 'package:advance/generated/assets.gen.dart';
import 'package:advance/presentation/widgets/images/app_image.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:advance/core/bloc_common/bloc/base_page.dart';
import 'package:advance/presentation/splash/splash_cubit.dart';
import 'package:gap/gap.dart';

@RoutePage()
class SplashPage extends BasePage<SplashCubit, SplashState> {
  const SplashPage({super.key});

  @override
  BasePageState createState() => _SplashPageState();
}

class _SplashPageState
    extends BasePageState<SplashPage, SplashCubit, SplashState> {
  @override
  Widget builder(BuildContext context, SplashCubit cubit, SplashState state) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Stack(
        children: [
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppImage(Assets.icons.icBook.path, width: 44, height: 44),
                Gap(8),
                Text(
                  'Hasty Book',
                  style: AppTextStyle.textBodyB3.copyWith(
                    color: BaseColor.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
