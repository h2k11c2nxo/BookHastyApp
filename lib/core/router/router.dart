import 'package:advance/core/router/router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:advance/presentation/forgot_password/forgot_password_page.dart';

final AppRouter appRouter = AppRouter();

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: LoginRoute.page),
    AutoRoute(page: OnBoardingRoute.page),
    AutoRoute(page: SuccessRoute.page),
    AutoRoute(page: OtpRoute.page),
    AutoRoute(page: VerifyOtpRoute.page),
    
    AutoRoute(page: ForgotPasswordRoute.page),];
}
