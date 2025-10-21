import 'package:advance/core/arguments/otp_args.dart';
import 'package:advance/core/enums/otp_type.dart';
import 'package:advance/core/extensions/widget_extensions.dart';
import 'package:advance/core/router/auth_guard.gr.dart';
import 'package:advance/core/styles/app_colors.dart';
import 'package:advance/core/styles/app_text_styles.dart';
import 'package:advance/generated/assets.gen.dart';
import 'package:advance/presentation/widgets/buttons/app_button.dart';
import 'package:advance/presentation/widgets/images/app_image.dart';
import 'package:advance/presentation/widgets/tap_detector/single_tap_detector.dart';
import 'package:advance/presentation/widgets/text_field/app_text_field_custom_widget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:advance/core/bloc_common/bloc/base_page.dart';
import 'package:advance/presentation/forgot_password/forgot_password_cubit.dart';
import 'package:gap/gap.dart';

@RoutePage()
class ForgotPasswordPage extends BasePage<ForgotPasswordCubit, ForgotPasswordState> {
  const ForgotPasswordPage({super.key});

  @override
  BasePageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends BasePageState<ForgotPasswordPage, ForgotPasswordCubit, ForgotPasswordState> {
  @override
  Widget builder(BuildContext context, ForgotPasswordCubit cubit, ForgotPasswordState state) {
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
          Text('Forgot Password', style: AppTextStyle.textHeadingH3),
          Gap(8),
          Text(
            'Please enter your phone number, we will send a verification code to your phone number.',
            style: AppTextStyle.textBodyB5.copyWith(color: GrayColor.s500),
          ),
          Gap(24),
          AppTextFieldCustomWidget(
            textFieldInputCustomColor: TextFieldInputCustomColor.custom(fillColor: GrayColor.s50),
            label: 'Phone Number',
            prefixIcon: AppImage(Assets.icons.icPhone, width: 24, height: 24),
          ),
          Gap(24),
          SizedBox(
            width: double.infinity,
            child: AppButton.text(
              title: 'Send',
              appButtonSize: AppButtonSize.newMedium(),
              onPress: () {
                final args = OtpArgs(otpType: OtpType.forgotPassword);
                context.router.push(OtpRoute(args: args));
              },
              appButtonColor: AppButtonColor.custom(backgroundColor: PrimaryColor.s500, contentColor: BaseColor.white),
            ),
          ),
        ],
      ).paddingAll(24),
    );
  }
}
