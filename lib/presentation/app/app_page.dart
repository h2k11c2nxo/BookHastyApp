import 'package:advance/core/bloc_common/bloc/base_page.dart';
import 'package:advance/core/di/injector.dart';
import 'package:advance/core/enums/auth_status.dart';
import 'package:advance/core/local_storage/share_preferences.dart';
import 'package:advance/core/logger/logger.dart';
import 'package:advance/core/router/router.dart';
import 'package:advance/core/stream/global_event.dart';
import 'package:advance/core/utils/app_utils.dart';
import 'package:advance/core/utils/toast_message_utils.dart';
import 'package:advance/presentation/app/app_cubit.dart';
import 'package:advance/presentation/app/app_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:toastification/toastification.dart';

import '../../core/router/router.gr.dart';

class App extends BasePage<AppCubit, AppState> {
  const App({super.key});

  @override
  BasePageState createState() => _AppState();
}

class _AppState extends BasePageState<App, AppCubit, AppState> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    getIt<AppUtils>().init();
    getIt<GlobalEvent>().messageStream.listen((event) {
      ToastMessageUtils.showOnMessageGlobal(event.messageType, event.title ?? '', event.content);
    });
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.openApp();
      context.setLocale(const Locale('vi'));
    });
  }

  @override
  Widget builder(BuildContext context, AppCubit cubit, AppState state) {
    return OverlaySupport.global(
      child: RefreshConfiguration(
        springDescription: const SpringDescription(mass: 1, stiffness: 364.73, damping: 35.2),
        headerBuilder: () => const MaterialClassicHeader(backgroundColor: Colors.blueAccent, color: Colors.white),
        footerBuilder: () => const ClassicFooter(),
        child: BlocListener<AppCubit, AppState>(
          listenWhen: (previous, current) => previous.authStatus != current.authStatus,
          listener: (context, state) {
            if (state.authStatus == AuthStatus.unauthenticated) {
              // final onBoarding = getIt<AppPreferences>().get<bool>(
              //   StorageKeys.onBoarding,
              // );
              // if (onBoarding != null) {
              //   appRouter.replace(LoginRoute());
              // } else {
              //   appRouter.replace(OnBoardingRoute());
              // }
              appRouter.replace(OnBoardingRoute());
            } else if (state.authStatus == AuthStatus.authenticated) {
              // appRouter.replaceAll([MainRoute()]);
            }
          },
          child: ToastificationWrapper(
            child: MaterialApp.router(
              routerDelegate: appRouter.delegate(),
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              routeInformationParser: appRouter.defaultRouteParser(),
              // title: F.title,
              theme: ThemeData(colorScheme: ColorScheme.fromSwatch(backgroundColor: Colors.white60)),
              debugShowCheckedModeBanner: false,
              builder: (context, child) {
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1)),
                  child: child!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
        WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.resumed:
        break;
      case AppLifecycleState.detached:
        break;
      case AppLifecycleState.hidden:
        break;
    }
    super.didChangeAppLifecycleState(state);
  }
}
