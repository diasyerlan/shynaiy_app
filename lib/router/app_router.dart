import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:shynaiy/screens/auth_screen.dart';
import 'package:shynaiy/screens/home_screen.dart';
import 'package:shynaiy/features/onboarding/onboarding_screen.dart';
import 'package:shynaiy/screens/splash_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, initial: true),
        AutoRoute(page: OnboardingRoute.page),
        AutoRoute(page: AuthRoute.page),
        AutoRoute(page: HomeRoute.page),
      ];
}
