import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/data/useCase/leaveRequest/LeaveRequestUseCase.dart';
import 'calendar_screen_event.dart';
import 'calendar_screen_state.dart';

class CalendarScreenBloc extends Bloc<CalendarScreenEvent, CalendarScreenState> {
  final LeaveRequestUseCase leaveRequestUseCase;

  CalendarScreenBloc({
    required this.leaveRequestUseCase,
  }) : super(CalendarInitialState()) {

    on<CalendarGetRequestEvent>((event, emit) async {
      emit(CalendarLoadingState());

      try {
        final leaveRequests = await leaveRequestUseCase.getLeaveRequests(event.day);

        if(leaveRequests == null) {
          emit(CalendarErrorState(error: "Failed to fetch leave requests"));
        } else {
          emit(CalendarLoadedState(employeeRequestData: leaveRequests));
        }
      } catch (e) {
        emit(CalendarErrorState(error: "Failed to fetch leave requests"));
      }
    });
  }
}
