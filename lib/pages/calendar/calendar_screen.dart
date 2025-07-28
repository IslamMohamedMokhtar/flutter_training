import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:training_flutter/blocs/calendarScreen/calendar_screen_bloc.dart';
import 'package:training_flutter/blocs/calendarScreen/calendar_screen_event.dart';
import 'package:training_flutter/blocs/calendarScreen/calendar_screen_state.dart';
import 'package:training_flutter/l10n/app_localizations.dart';
import 'package:training_flutter/widgets/BottomSheetCell.dart';
import 'package:training_flutter/widgets/EmployeeRequestCard.dart';
import 'package:training_flutter/widgets/filterButton.dart';
import 'package:get_it/get_it.dart';
import 'package:training_flutter/utils/app_router.dart';
import '../../widgets/GradientButton.dart';
import '../../widgets/calendar_pop_up.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context);

    if (appLocalizations == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return BlocProvider(
      create:
          (context) =>
      GetIt.instance<CalendarScreenBloc>()
        ..add(
          CalendarGetRequestEvent(day: getTodayFormatted(DateTime.now())),
        ), // Initialize the BLoC
      child: _CalendarScreenContent(appLocalizations: appLocalizations),
    );
  }
}

String getTodayFormatted(DateTime now) {
  final formatter = DateFormat('M/d/yyyy');
  return formatter.format(now);
}

class _CalendarScreenContent extends StatelessWidget {
  final AppLocalizations appLocalizations;

  const _CalendarScreenContent({required this.appLocalizations});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appLocalizations.calendarTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: FilterButton(
              title: "title",
              icon: Icons.filter_list,
              width: double.infinity,
              onPressed: () {
                showCalendarPopup(context: context, onDateSelected: (value){
                  context.read<CalendarScreenBloc>().add(CalendarGetRequestEvent(day: getTodayFormatted(value)));
                });
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<CalendarScreenBloc, CalendarScreenState>(
              builder: (context, state) {
                if (state is CalendarLoadingState) {
                  return ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: EmployeeRequestCard(isLoading: true),
                      );
                    },
                  );
                } else if (state is CalendarErrorState) {
                  return Center(child: Text("Error: ${state.error}"));
                } else if (state is CalendarLoadedState) {
                  return ListView.builder(
                    itemCount: state.employeeRequestData.length,
                    itemBuilder: (context, index) {
                      final item = state.employeeRequestData[index];
                      return ListTile(
                        title: EmployeeRequestCard(
                          title: item.title,
                          location: item.location,
                          policyName: item.policyName,
                          borderColor: item.color,
                          icon:
                          "https://core2.day-off.app/Dayoff-v2/${item
                              .profilePicture}?w=500&h=500",
                          emailCallback: () {},
                          phoneCallback: () {},
                          cellClicked: () {
                            _showBottomSheet(context);
                          },
                        ),
                      );
                    },
                  );
                }
                return const Center(child: Text("No data available"));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: GradientButton(
              text: "Request day off",
              onPressed: () {
                AppRouter.router.push(AppRouter.leaveRequestPath);
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BottomSheetCell(title: appLocalizations.bottomSheetEditTitle,
                  iconData: Icons.edit,
                  callback: () {}),
              BottomSheetCell(title: appLocalizations.bottomSheetDeleteTitle,
                  iconData: Icons.delete,
                  callback: () {})
            ],
          ),
        );
      },
    );
  }
}
