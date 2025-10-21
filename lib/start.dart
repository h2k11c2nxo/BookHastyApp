import 'dart:async';
import 'package:advance/core/bloc_common/entities/error_entity.dart';
import 'package:advance/core/constants/constants.dart';
import 'package:advance/core/di/injector.dart';
import 'package:advance/presentation/app/app_page.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/logger/logger.dart';
import 'presentation/app/app_cubit.dart';

// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
// }

Future<void> start() async {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      configureDependencies();
      // await Firebase.initializeApp();initializeApp
      // FirebaseMessaging.onBackgroundMessage.call(
      //   _firebaseMessagingBackgroundHandler,
      // );
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitDown,
        DeviceOrientation.portraitUp,
      ]).then((_) {
        Bloc.observer = SimpleBlocObserver();
        runApp(
          EasyLocalization(
            supportedLocales: Constants.supportedLanguage,
            path: 'assets/localizations',
            fallbackLocale: Constants.defaultLanguage,
            startLocale: Constants.defaultLanguage,
            child: BlocProvider(
              create: (context) => getIt<AppCubit>(),
              child: App(),
            ),
          ),
        );
      });
    },
    (error, stackTrace) {
      if (error is ErrorEntity && error is! NullPointerErrorEntity) {
        loggerNoStack.e('${error.runtimeType}: ${error.message}');
      } else {
        logger.e('$error $stackTrace');
      }
    },
  );
}

class SimpleBlocObserver extends BlocObserver {
  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onTransition(
    Bloc<dynamic, dynamic> bloc,
    Transition<dynamic, dynamic> transition,
  ) {
    super.onTransition(bloc, transition);
  }

  @override
  void onCreate(bloc) {
    loggerNoStack.i('Bloc ${bloc.runtimeType} Created');
    super.onCreate(bloc);
  }

  @override
  void onChange(bloc, change) {
    loggerNoStack.i(
      'Bloc ${bloc.runtimeType} State Changed:\nCurrent State: ${change.currentState}\nNext State:    ${change.nextState}',
    );

    super.onChange(bloc, change);
  }

  @override
  void onClose(bloc) {
    loggerNoStack.i('Bloc ${bloc.runtimeType} Closed');
    super.onClose(bloc);
  }
}
