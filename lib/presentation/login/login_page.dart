import 'package:advance/core/arguments/otp_args.dart';
import 'package:advance/core/enums/auth_type.dart';
import 'package:advance/core/enums/otp_type.dart';
import 'package:advance/core/extensions/widget_extensions.dart';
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
import 'package:advance/presentation/login/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../core/router/router.gr.dart';

@RoutePage()
class LoginPage extends BasePage<LoginCubit, LoginState> {
  const LoginPage({super.key, this.authType = AuthType.login});
  final AuthType authType;

  @override
  BasePageState createState() => _LoginPageState();
}

class _LoginPageState extends BasePageState<LoginPage, LoginCubit, LoginState> {
  @override
  void initState() {
    super.initState();
    cubit.setAuthType(widget.authType);
  }

  @override
  Widget builder(BuildContext context, LoginCubit cubit, LoginState state) {
    return BlocSelector<LoginCubit, LoginState, AuthType>(
      selector: (state) => state.authType,

      builder: (context, type) {
        return Scaffold(
          body: BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SingleTapDetector(
                    onTap: context.back,
                    child: Padding(
                      padding: EdgeInsets.only(top: 26 + MediaQuery.paddingOf(context).top),
                      child: AppImage(Assets.icons.icArrowLeft, width: 24, height: 24),
                    ),
                  ),
                  Gap(16),
                  Row(
                    children: [
                      Text(type.title, style: AppTextStyle.textHeadingH3.copyWith(color: GrayColor.s900)),
                      Gap(8),
                      AppImage(Assets.icons.icHand.path, width: 24, height: 24),
                    ],
                  ),
                  Gap(8),
                  Text(type.description, style: AppTextStyle.textBodyB4.copyWith(color: GrayColor.s500)),
                  Gap(24),
                  if (type == AuthType.register) ...[
                    AppTextFieldCustomWidget(
                      label: 'Name',
                      textFieldInputCustomColor: TextFieldInputCustomColor.custom(enabledBorderColor: BaseColor.white),
                      onChanged: cubit.onNameChanged,
                    ),
                    Gap(16),
                  ],
                  AppTextFieldCustomWidget(
                    label: 'Phone',
                    textFieldInputCustomColor: TextFieldInputCustomColor.custom(enabledBorderColor: BaseColor.white),
                    onChanged: cubit.onChangedPhone,
                  ),
                  Gap(16),
                  AppTextFieldCustomWidget(
                    label: 'Password',
                    obscureText: true,
                    textFieldInputCustomColor: TextFieldInputCustomColor.custom(enabledBorderColor: BaseColor.white),
                    onChanged: cubit.onChangedPassword,
                  ),
                  Gap(16),
                  type == AuthType.login
                      ? SingleTapDetector(
                          onTap: () {
                            context.router.push(ForgotPasswordRoute());
                          },
                          child: Text('Forgot Password?', style: AppTextStyle.textBodyB5),
                        )
                      : SizedBox.shrink(),
                  if (type == AuthType.register && state.password != null) ...[
                    BlocBuilder<LoginCubit, LoginState>(
                      builder: (context, state) {
                        return Column(
                          children: [
                            Row(
                              children: [
                                AppImage(state.iconUrlOne, width: 16, height: 16),
                                Gap(12),
                                Text(
                                  'Minimum 8 characters',
                                  style: AppTextStyle.textCaptionC5.copyWith(color: GrayColor.s500),
                                ),
                              ],
                            ),
                            Gap(8),
                            Row(
                              children: [
                                AppImage(state.iconUrlTwo, width: 16, height: 16),
                                Gap(12),
                                Text(
                                  'Atleast 1 number (1-9)',
                                  style: AppTextStyle.textCaptionC5.copyWith(color: GrayColor.s500),
                                ),
                              ],
                            ),
                            Gap(8),
                            Row(
                              children: [
                                AppImage(state.iconUrlThree, width: 16, height: 16),
                                Gap(12),
                                Text(
                                  'Atleast lowercase or uppercase letters',
                                  style: AppTextStyle.textCaptionC5.copyWith(color: GrayColor.s500),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                  Gap(24),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton.text(
                          title: type.titleButton,
                          appButtonSize: AppButtonSize.newMedium(),
                          onPress: () async {
                            final result = await cubit.onTapLogin();
                            if (result) {
                              if (context.mounted) {
                                final args = OtpArgs(otpType: OtpType.register);
                                context.router.push(OtpRoute(args: args));
                              }
                            }
                          },
                          appButtonColor: AppButtonColor.custom(
                            backgroundColor: PrimaryColor.s500,
                            contentColor: BaseColor.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(24),
                  SingleTapDetector(
                    onTap: () {
                      cubit.updateType(type);
                    },
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: type.buttonTitle,
                              style: AppTextStyle.textBodyB4.copyWith(color: GrayColor.s500),
                            ),
                            TextSpan(
                              text: type.buttonActionTitle,
                              style: AppTextStyle.textBodyB4.copyWith(color: PrimaryColor.s500),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (type == AuthType.login) ...[
                    Gap(24),
                    Row(
                      children: [
                        Expanded(child: Divider(color: GrayColor.s200, height: 2)),
                        Gap(8),
                        Text('Or with', style: AppTextStyle.textBodyB5.copyWith(color: GrayColor.s500)),
                        Gap(8),
                        Expanded(child: Divider(color: GrayColor.s200)),
                      ],
                    ),
                    Gap(24),
                    Row(
                      children: [
                        Expanded(
                          child: AppButton.textIcon(
                            title: 'Sign in with Google',
                            icon: AppImage(Assets.icons.icGoogle),
                            appButtonSize: AppButtonSize.newSmallNoPadding(),
                            onPress: () {},
                            appButtonColor: AppButtonColor.custom(
                              backgroundColor: BaseColor.white,
                              contentColor: GrayColor.s900,
                              borderColor: GrayColor.s200,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(8),
                    Row(
                      children: [
                        Expanded(
                          child: AppButton.textIcon(
                            title: 'Sign in with Apple',
                            icon: AppImage(Assets.icons.icApple),
                            appButtonSize: AppButtonSize.newSmallNoPadding(),
                            onPress: () {},
                            appButtonColor: AppButtonColor.custom(
                              backgroundColor: BaseColor.white,
                              contentColor: GrayColor.s900,
                              borderColor: GrayColor.s200,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ).paddingSymmetric(horizontal: 24);
            },
          ),
          bottomNavigationBar: type == AuthType.register
              ? Padding(
                  padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom + 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'By clicking Register, you agree to our ',
                        style: AppTextStyle.textBodyB5.copyWith(color: GrayColor.s500),
                      ),
                      Text('Terms and Data Policy.', style: AppTextStyle.textBodyB5.copyWith(color: PrimaryColor.s500)),
                    ],
                  ),
                )
              : SizedBox.shrink(),
        );
      },
    );
  }
}
