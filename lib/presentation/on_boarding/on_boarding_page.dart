import 'package:advance/core/bloc_common/bloc/base_page.dart';
import 'package:advance/core/enums/auth_type.dart';
import 'package:advance/core/enums/on_boarding_step.dart';
import 'package:advance/core/styles/app_colors.dart';
import 'package:advance/core/styles/app_text_styles.dart';
import 'package:advance/presentation/on_boarding/on_boarding_cubit.dart';
import 'package:advance/presentation/widgets/buttons/app_button.dart';
import 'package:advance/presentation/widgets/images/app_image.dart';
import 'package:advance/presentation/widgets/tap_detector/single_tap_detector.dart';
import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:advance/core/router/router.gr.dart';

@RoutePage()
class OnBoardingPage extends BasePage<OnBoardingCubit, OnBoardingState> {
  const OnBoardingPage({super.key});

  @override
  BasePageState createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends BasePageState<OnBoardingPage, OnBoardingCubit, OnBoardingState> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  void nextPage() {
    if (cubit.currentPage < OnBoardingStep.values.length - 1) {
      _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
    } else {
      finishStep();
    }
  }

  void finishStep() {
    cubit.setOnBoarding();
    context.router.push(LoginRoute(authType: AuthType.register));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget builder(BuildContext context, OnBoardingCubit cubit, OnBoardingState state) {
    return Scaffold(
      backgroundColor: BaseColor.white,
      body: BlocBuilder<OnBoardingCubit, OnBoardingState>(
        builder: (context, state) {
          final step = OnBoardingStep.values[state.currentPage];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(16 + MediaQuery.paddingOf(context).top),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) => cubit.onPageChanged(index: index),
                        itemCount: OnBoardingStep.values.length,
                        itemBuilder: (_, index) => _buildContent(step: step),
                        physics: NeverScrollableScrollPhysics(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDotsIndicator(int currentIndex, int total) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final isActive = i == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 8 : 4,
          height: isActive ? 8 : 4,
          decoration: BoxDecoration(color: isActive ? PrimaryColor.s500 : GrayColor.s200, shape: BoxShape.circle),
        );
      }),
    );
  }

  Widget _buildContent({required OnBoardingStep step}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SingleTapDetector(
          onTap: finishStep,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text('Skip', style: AppTextStyle.textBodyB5.copyWith(color: PrimaryColor.s500)),
          ),
        ),
        Gap(14),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 28),
          child: AppImage(step.bgImagePath, fit: BoxFit.cover),
        ),
        Gap(14),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 66),
          child: Text(
            textAlign: TextAlign.center,
            step.title,
            style: AppTextStyle.textHeadingH3.copyWith(color: GrayColor.s900),
          ),
        ),
        Gap(12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 42),
          child: Text(
            textAlign: TextAlign.center,
            step.description,
            style: AppTextStyle.textBodyB4.copyWith(color: GrayColor.s500),
          ),
        ),
        Gap(28),
        BlocSelector<OnBoardingCubit, OnBoardingState, int>(
          selector: (state) => state.currentPage,
          builder: (context, currentPage) {
            return _buildDotsIndicator(currentPage, 3);
          },
        ),
        Gap(32),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: AppButton.text(
            title: step.titleButton,
            appButtonSize: AppButtonSize.medium(),
            onPress: () {
              nextPage();
            },
            appButtonColor: AppButtonColor.custom(backgroundColor: PrimaryColor.s500, contentColor: BaseColor.white),
          ),
        ),
        Gap(8),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: AppButton.text(
            title: 'Sign in',
            appButtonSize: AppButtonSize.medium(),
            onPress: () {
              context.router.push(LoginRoute(authType: AuthType.login));
            },
            appButtonColor: AppButtonColor.custom(backgroundColor: PrimaryColor.s200, contentColor: PrimaryColor.s500),
          ),
        ),
      ],
    );
  }
}
