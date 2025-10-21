import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:advance/core/bloc_common/bloc/base_page.dart';
import 'package:advance/presentation/verify_otp/verify_otp_cubit.dart';

@RoutePage()
class VerifyOtpPage extends BasePage<VerifyOtpCubit, VerifyOtpState> {
  const VerifyOtpPage({super.key});

  @override
  BasePageState createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends BasePageState<VerifyOtpPage, VerifyOtpCubit, VerifyOtpState> {
  @override
  Widget builder(BuildContext context, VerifyOtpCubit cubit, VerifyOtpState state) {
    return Scaffold();
  }
}
