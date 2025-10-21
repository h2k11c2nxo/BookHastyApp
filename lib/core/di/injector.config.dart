// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:advance/core/local_storage/share_preferences.dart' as _i17;
import 'package:advance/core/stream/global_event.dart' as _i978;
import 'package:advance/core/utils/app_utils.dart' as _i290;
import 'package:advance/presentation/app/app_cubit.dart' as _i442;
import 'package:advance/presentation/forgot_password/forgot_password_cubit.dart'
    as _i200;
import 'package:advance/presentation/login/login_cubit.dart' as _i858;
import 'package:advance/presentation/on_boarding/on_boarding_cubit.dart'
    as _i363;
import 'package:advance/presentation/otp/otp_cubit.dart' as _i264;
import 'package:advance/presentation/splash/splash_cubit.dart' as _i880;
import 'package:advance/presentation/verify_otp/verify_otp_cubit.dart' as _i888;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i17.AppPreferences>(
      () => _i17.AppPreferences(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i880.SplashCubit>(() => _i880.SplashCubit());
    gh.factory<_i888.VerifyOtpCubit>(() => _i888.VerifyOtpCubit());
    gh.factory<_i264.OtpCubit>(() => _i264.OtpCubit());
    gh.factory<_i858.LoginCubit>(() => _i858.LoginCubit());
    gh.factory<_i200.ForgotPasswordCubit>(() => _i200.ForgotPasswordCubit());
    gh.lazySingleton<_i978.GlobalEvent>(() => _i978.GlobalEvent());
    gh.lazySingleton<_i290.AppUtils>(() => _i290.AppUtils());
    gh.factory<_i363.OnBoardingCubit>(
      () => _i363.OnBoardingCubit(gh<_i17.AppPreferences>()),
    );
    gh.factory<_i442.AppCubit>(() => _i442.AppCubit(gh<_i17.AppPreferences>()));
    return this;
  }
}

class _$RegisterModule extends _i17.RegisterModule {}
