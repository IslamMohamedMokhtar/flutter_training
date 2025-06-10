import 'package:go_router/go_router.dart';

import 'package:training_flutter/pages/dashboard/dashboard_page.dart';
import 'package:training_flutter/pages/login/login_page.dart';
import 'package:training_flutter/pages/signUp/signup_page.dart';

class AppRouter {
  AppRouter._();

  static const String dashboardRouteName = 'dashboard';
  static const String loginRouteName = 'login';
  static const String signUpRouteName = 'signUp';

  static const String dashboardPath = '/';
  static const String loginPath = '/login';
  static const String signUpPath = '/signUp';

  static GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    routes: <GoRoute>[
      GoRoute(
        name: dashboardRouteName,
        path: dashboardPath,
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        name: loginRouteName,
        path: loginPath,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        name: signUpRouteName,
        path: signUpPath,
        builder: (context, state) => const SignUpPage(),
      ),
    ],
  );
}
