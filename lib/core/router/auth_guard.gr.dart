// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:advance/core/arguments/otp_args.dart' as _i11;
import 'package:advance/core/arguments/success_args.dart' as _i12;
import 'package:advance/core/enums/auth_type.dart' as _i10;
import 'package:advance/presentation/forgot_password/forgot_password_page.dart'
    as _i1;
import 'package:advance/presentation/login/login_page.dart' as _i2;
import 'package:advance/presentation/on_boarding/on_boarding_page.dart' as _i3;
import 'package:advance/presentation/otp/otp_page.dart' as _i4;
import 'package:advance/presentation/splash/splash_page.dart' as _i5;
import 'package:advance/presentation/success/success_page.dart' as _i6;
import 'package:advance/presentation/verify_otp/verify_otp_page.dart' as _i7;
import 'package:auto_route/auto_route.dart' as _i8;
import 'package:flutter/material.dart' as _i9;

/// generated route for
/// [_i1.ForgotPasswordPage]
class ForgotPasswordRoute extends _i8.PageRouteInfo<void> {
  const ForgotPasswordRoute({List<_i8.PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return _i8.WrappedRoute(child: const _i1.ForgotPasswordPage());
    },
  );
}

/// generated route for
/// [_i2.LoginPage]
class LoginRoute extends _i8.PageRouteInfo<LoginRouteArgs> {
  LoginRoute({
    _i9.Key? key,
    _i10.AuthType authType = _i10.AuthType.login,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         LoginRoute.name,
         args: LoginRouteArgs(key: key, authType: authType),
         initialChildren: children,
       );

  static const String name = 'LoginRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<LoginRouteArgs>(
        orElse: () => const LoginRouteArgs(),
      );
      return _i8.WrappedRoute(
        child: _i2.LoginPage(key: args.key, authType: args.authType),
      );
    },
  );
}

class LoginRouteArgs {
  const LoginRouteArgs({this.key, this.authType = _i10.AuthType.login});

  final _i9.Key? key;

  final _i10.AuthType authType;

  @override
  String toString() {
    return 'LoginRouteArgs{key: $key, authType: $authType}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! LoginRouteArgs) return false;
    return key == other.key && authType == other.authType;
  }

  @override
  int get hashCode => key.hashCode ^ authType.hashCode;
}

/// generated route for
/// [_i3.OnBoardingPage]
class OnBoardingRoute extends _i8.PageRouteInfo<void> {
  const OnBoardingRoute({List<_i8.PageRouteInfo>? children})
    : super(OnBoardingRoute.name, initialChildren: children);

  static const String name = 'OnBoardingRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return _i8.WrappedRoute(child: const _i3.OnBoardingPage());
    },
  );
}

/// generated route for
/// [_i4.OtpPage]
class OtpRoute extends _i8.PageRouteInfo<OtpRouteArgs> {
  OtpRoute({
    _i9.Key? key,
    required _i11.OtpArgs args,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         OtpRoute.name,
         args: OtpRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'OtpRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<OtpRouteArgs>();
      return _i8.WrappedRoute(
        child: _i4.OtpPage(key: args.key, args: args.args),
      );
    },
  );
}

class OtpRouteArgs {
  const OtpRouteArgs({this.key, required this.args});

  final _i9.Key? key;

  final _i11.OtpArgs args;

  @override
  String toString() {
    return 'OtpRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OtpRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}

/// generated route for
/// [_i5.SplashPage]
class SplashRoute extends _i8.PageRouteInfo<void> {
  const SplashRoute({List<_i8.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return _i8.WrappedRoute(child: const _i5.SplashPage());
    },
  );
}

/// generated route for
/// [_i6.SuccessPage]
class SuccessRoute extends _i8.PageRouteInfo<SuccessRouteArgs> {
  SuccessRoute({
    _i9.Key? key,
    required _i12.SuccessArgs args,
    List<_i8.PageRouteInfo>? children,
  }) : super(
         SuccessRoute.name,
         args: SuccessRouteArgs(key: key, args: args),
         initialChildren: children,
       );

  static const String name = 'SuccessRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SuccessRouteArgs>();
      return _i6.SuccessPage(key: args.key, args: args.args);
    },
  );
}

class SuccessRouteArgs {
  const SuccessRouteArgs({this.key, required this.args});

  final _i9.Key? key;

  final _i12.SuccessArgs args;

  @override
  String toString() {
    return 'SuccessRouteArgs{key: $key, args: $args}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SuccessRouteArgs) return false;
    return key == other.key && args == other.args;
  }

  @override
  int get hashCode => key.hashCode ^ args.hashCode;
}

/// generated route for
/// [_i7.VerifyOtpPage]
class VerifyOtpRoute extends _i8.PageRouteInfo<void> {
  const VerifyOtpRoute({List<_i8.PageRouteInfo>? children})
    : super(VerifyOtpRoute.name, initialChildren: children);

  static const String name = 'VerifyOtpRoute';

  static _i8.PageInfo page = _i8.PageInfo(
    name,
    builder: (data) {
      return _i8.WrappedRoute(child: const _i7.VerifyOtpPage());
    },
  );
}
