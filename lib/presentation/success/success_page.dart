import 'package:advance/core/arguments/success_args.dart';
import 'package:advance/core/extensions/widget_extensions.dart';
import 'package:advance/core/styles/app_colors.dart';
import 'package:advance/core/styles/app_text_styles.dart';
import 'package:advance/generated/assets.gen.dart';
import 'package:advance/presentation/widgets/buttons/app_button.dart';
import 'package:advance/presentation/widgets/images/app_image.dart';
import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

@RoutePage()
class SuccessPage extends StatefulWidget {
  const SuccessPage({super.key, required this.args});
  final SuccessArgs args;

  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppImage(Assets.icons.icSuccess, fit: BoxFit.cover),
            Gap(40),
            Text(widget.args.title, style: AppTextStyle.textHeadingH3),
            Gap(8),
            Text(
              textAlign: TextAlign.center,
              widget.args.description,
              style: AppTextStyle.textBodyB5.copyWith(color: GrayColor.s500),
            ),
            Gap(40),
            SizedBox(
              width: double.infinity,
              child: AppButton.text(
                title: widget.args.titleButton,
                appButtonSize: AppButtonSize.newMedium(),
                onPress: () {
                  widget.args.onPress.call();
                  // context.router.replaceAll([LoginRoute(authType: AuthType.login)]);
                },
                appButtonColor: AppButtonColor.custom(
                  backgroundColor: PrimaryColor.s500,
                  contentColor: BaseColor.white,
                ),
              ),
            ),
          ],
        ),
      ).paddingAll(24),
    );
  }
}
