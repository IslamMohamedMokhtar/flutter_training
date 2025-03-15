import 'package:equatable/equatable.dart';
import 'package:training_flutter/model/EmployeeRequestData.dart';

abstract class CalendarScreenState extends Equatable {
  const CalendarScreenState();

  @override
  List<Object> get props => [];
}

// ✅ Initial state before any action
class CalendarInitialState extends CalendarScreenState {}

// 🔄 Loading state when fetching data
class CalendarLoadingState extends CalendarScreenState {}

// ✅ Successfully loaded state
class CalendarLoadedState extends CalendarScreenState {
  final List<EmployeeRequestData> employeeRequestData;

  const CalendarLoadedState({required this.employeeRequestData});

  @override
  List<Object> get props => [employeeRequestData];
}

// ❌ Error state if API fails
class CalendarErrorState extends CalendarScreenState {
  final String error;

  const CalendarErrorState({required this.error});

  @override
  List<Object> get props => [error];
}
