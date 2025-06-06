import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/injection_container.dart';
import 'package:training_flutter/l10n/app_localizations.dart';
import 'package:training_flutter/pages/dashboard/dashboard_page.dart';
import 'package:training_flutter/pages/signUp/signup_page.dart';
import 'package:training_flutter/theme.dart';
import 'package:training_flutter/utils/share_preferences_helper.dart';
import 'blocs/mainScreen/main_screen_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator(); // Ensure dependencies are ready before running the app
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final SharedPreferencesHelper sharedPrefsHelper = sl<SharedPreferencesHelper>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainScreenBloc(),
      child: MaterialApp(
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: ThemeMode.system,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        home: (sharedPrefsHelper.getToken() != null && sharedPrefsHelper.getToken()!.isNotEmpty) ? const DashboardPage() : const SignUpPage(),
      ),
    );
  }
}
