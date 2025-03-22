import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/mainScreen/main_screen_bloc.dart';
import '../../blocs/mainScreen/main_screen_event.dart';
import '../../blocs/mainScreen/main_screen_state.dart';
import '../../l10n/app_localizations.dart';
import '../../model/NavItem.dart';
import '../../widgets/BottomNavBar.dart';
import '../balance/balance_page.dart';
import '../calendar/calendar_screen.dart';
import '../setting/setting_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainScreenBloc, MainScreenState>(
      builder: (context, state) {
        final appLocalizations = AppLocalizations.of(context);
        if (appLocalizations == null) {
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
        return CalendarScreen();
      case 1:
        return BalanceScreen();
      case 2:
        return SettingPage();
      default:
        return const Center(child: Text("Other screen"));
    }
  }
}
