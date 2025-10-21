import 'package:advance/core/arguments/otp_args.dart';
import 'package:advance/core/arguments/success_args.dart';
import 'package:advance/core/enums/auth_type.dart';
import 'package:advance/core/enums/otp_type.dart';
import 'package:advance/core/extensions/widget_extensions.dart';
import 'package:advance/core/router/auth_guard.gr.dart';
import 'package:advance/core/styles/app_colors.dart';
import 'package:advance/core/styles/app_text_styles.dart';
import 'package:advance/generated/assets.gen.dart';
import 'package:advance/presentation/widgets/buttons/app_button.dart';
import 'package:advance/presentation/widgets/images/app_image.dart';
import 'package:advance/presentation/widgets/pinput/app_pinput.dart';
import 'package:advance/presentation/widgets/tap_detector/single_tap_detector.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:advance/core/bloc_common/bloc/base_page.dart';
import 'package:advance/presentation/otp/otp_cubit.dart';
import 'package:gap/gap.dart';

@RoutePage()
class OtpPage extends BasePage<OtpCubit, OtpState> {
  const OtpPage({super.key, required this.args});
  final OtpArgs args;

  @override
  BasePageState createState() => _OtpPageState();
}

class _OtpPageState extends BasePageState<OtpPage, OtpCubit, OtpState> {
  @override
  Widget builder(BuildContext context, OtpCubit cubit, OtpState state) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleTapDetector(
            onTap: context.back,
            child: Padding(
              padding: EdgeInsets.only(top: 26 + MediaQuery.paddingOf(context).top),
              child: AppImage(Assets.icons.icArrowLeft, width: 24, height: 24),
            ),
          ),
          Gap(24),
          Center(
            child: Column(
              children: [
                Text('Verification Code ', style: AppTextStyle.textHeadingH3),
                Gap(8),
                Text(
                  'Please enter the code we just sent to your mobile number',
                  textAlign: TextAlign.center,
                  style: AppTextStyle.textBodyB5.copyWith(color: GrayColor.s500),
                ),
                Text('0974718499', style: AppTextStyle.textBodyB5),
                Gap(40),
                AppPinPut(),
                Gap(24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'If you didn’t receive a code?',
                      style: AppTextStyle.textBodyB6.copyWith(color: GrayColor.s500),
                    ),
                    Gap(2),
                    Text('Resend', style: AppTextStyle.textBodyB6.copyWith(color: PrimaryColor.s500)),
                  ],
                ),
              ],
            ),
          ),
          Gap(40),
          SizedBox(
            width: double.infinity,
            child: AppButton.text(
              title: 'Continue',
              appButtonSize: AppButtonSize.newMedium(),
              onPress: () {
                if (widget.args.otpType == OtpType.register) {
                  context.router.replaceAll([
                    SuccessRoute(
                      args: SuccessArgs(
                        title: 'Registration Successful',
                        description: 'Your account has been created successfully.',
                        titleButton: 'Login Now',
                        onPress: () {
                          context.router.replaceAll([LoginRoute(authType: AuthType.login)]);
                        },
                      ),
                    ),
                  ]);
                } else if (widget.args.otpType == OtpType.forgotPassword) {
                  context.router.replace(ResetPasswordRoute());
                }
              },
              appButtonColor: AppButtonColor.custom(backgroundColor: PrimaryColor.s500, contentColor: BaseColor.white),
            ),
          ),
        ],
      ).paddingAll(24),
    );
  }
}
