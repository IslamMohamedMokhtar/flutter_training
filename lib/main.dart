import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/injection_container.dart';
import 'package:training_flutter/l10n/app_localizations.dart';
import 'package:training_flutter/theme.dart';
import 'package:training_flutter/utils/app_router.dart';
import 'package:training_flutter/utils/notification_service.dart';
import 'blocs/mainScreen/main_screen_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  await NotificationService().init();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MainScreenBloc(),
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: ThemeMode.system,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
