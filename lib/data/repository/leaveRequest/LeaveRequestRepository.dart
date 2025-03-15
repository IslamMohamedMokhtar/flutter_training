import 'package:training_flutter/data/datasources/models/EmployeeRequest/AcceptedRequests.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayRequest.dart';

abstract class LeaveRequestRepository{
  Future<List<AcceptedRequests>?> getLeaveRequests(LeaveRequestPerDayRequest request);
}