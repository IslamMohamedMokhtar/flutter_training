import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/injection_container.dart';
import 'package:training_flutter/l10n/app_localizations.dart';
import 'package:training_flutter/pages/calendar/calendar_screen.dart';
import 'package:training_flutter/screens/balanceScreen.dart';

import 'blocs/mainScreen/main_screen_bloc.dart';
import 'blocs/mainScreen/main_screen_event.dart';
import 'blocs/mainScreen/main_screen_state.dart';
import 'blocs/counter/counter_bloc.dart';
import 'widgets/BottomNavBar.dart';
import 'model/NavItem.dart';

void main() {
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainScreenBloc(),
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        home: const MainScreen(),
      ),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainScreenBloc, MainScreenState>(
      builder: (context, state) {
        // Ensure localization is available
        final appLocalizations = AppLocalizations.of(context);
        if (appLocalizations == null) {
          // Return a loading indicator or placeholder until localization is ready
          return const Center(child: CircularProgressIndicator());
        }

        return Scaffold(
          body: _getScreen(state.selectedIndex),
          bottomNavigationBar: BottomNavBar(
            selectedIndex: state.selectedIndex,
            onItemTapped: (index) =>
                context.read<MainScreenBloc>().add(NavBarClickEvent(index)),
            data: [
              NavItem(Icons.calendar_month, appLocalizations.calendarTitle),
              NavItem(Icons.circle, appLocalizations.balanceTitle),
              NavItem(Icons.settings, appLocalizations.settingTitle),
            ],
          ),
        );
      },
    );
  }

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return BlocProvider(
          create: (context) => CounterBloc(),
          child: const CalendarScreen(),
        );
      case 1:
        return BalanceScreen();
      default:
        return const Center(child: Text("Other screen"));
    }
  }
}