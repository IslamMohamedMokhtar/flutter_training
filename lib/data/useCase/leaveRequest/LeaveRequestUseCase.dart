import 'package:training_flutter/model/EmployeeRequestData.dart';

abstract class LeaveRequestUseCase{
  Future<List<EmployeeRequestData>?> getLeaveRequests(String day);
}