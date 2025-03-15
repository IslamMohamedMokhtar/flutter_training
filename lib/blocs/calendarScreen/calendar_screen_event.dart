import 'package:equatable/equatable.dart';

abstract class CalendarScreenEvent extends Equatable {
  const CalendarScreenEvent();

  @override
  List<Object> get props => [];
}

// ✅ Event to fetch leave requests for a specific day
class CalendarGetRequestEvent extends CalendarScreenEvent {
  final String day;

  const CalendarGetRequestEvent({required this.day});

  @override
  List<Object> get props => [day];
}
