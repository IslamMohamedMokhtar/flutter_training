import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:training_flutter/pages/dashboard/dashboard_page.dart';
import 'package:training_flutter/pages/leave_request/leave_request_screen.dart';
import 'package:training_flutter/pages/login/login_page.dart';
import 'package:training_flutter/pages/signUp/signup_page.dart';
import 'package:training_flutter/utils/share_preferences_helper.dart';

import '../injection_container.dart';

class AppRouter {
  static final SharedPreferencesHelper _prefs = sl<SharedPreferencesHelper>();

  AppRouter._();

  static const String dashboardRouteName = 'dashboard';
  static const String loginRouteName = 'login';
  static const String signUpRouteName = 'signUp';
  static const String leaveRequestRouteName = 'leaveRequest';

  static const String dashboardPath = '/';
  static const String loginPath = '/login';
  static const String signUpPath = '/signUp';
  static const String leaveRequestPath = '/leaveRequest';

  static GoRouter get router => _router;
  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();
  static final GoRouter _router = GoRouter(
    navigatorKey: rootNavigatorKey,
    redirect: (context, state) {
      final hasToken = _prefs.getToken()?.isNotEmpty == true;
      final location = state.uri.toString();

      final goingToAuth = location == loginPath || location == signUpPath;

      if (!hasToken && !goingToAuth) return signUpPath;
      if (hasToken && goingToAuth) return dashboardPath;

      return null;
    },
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
      GoRoute(
        name: leaveRequestRouteName,
        path: leaveRequestPath,
        builder: (context, state) => const LeaveRequestScreen(),
      ),
    ],
  );
}
