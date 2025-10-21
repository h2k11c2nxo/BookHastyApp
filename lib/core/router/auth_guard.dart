import 'package:advance/core/di/injector.dart';
import 'package:advance/core/local_storage/share_preferences.dart';
import 'package:advance/core/logger/logger.dart';
import 'package:advance/core/router/router.gr.dart';
import 'package:auto_route/auto_route.dart';

@AutoRouterConfig()
class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authenticated = getIt<AppPreferences>().get<String>(StorageKeys.accessToken);
    if (authenticated != null) {
      resolver.next();
    } else {
      resolver.redirectUntil(LoginRoute());
    }
  }
}
