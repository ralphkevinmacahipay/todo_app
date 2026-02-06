import 'package:auto_route/auto_route.dart';
import 'package:todo_app/features/login_feature/presentation/login_screen.dart';
import 'package:todo_app/features/registration_feature/presentation/registration_screen.dart';
import 'package:todo_app/features/splash_feature/presentation/splash_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
    ///
    AutoRoute(page: SplashRoute.page, path: "/splash", initial: true),
    AutoRoute(page: RegistrationRoute.page, path: "/registration"),
    AutoRoute(page: LoginRoute.page, path: "/login"),
  ];
}
