import 'package:training_flutter/data/datasources/models/EmployeeRequest/AcceptedRequests.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDay.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayRequest.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayResponse.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepository.dart';
import 'package:training_flutter/service/DioService.dart';

class LeaveRequestRepositoryImpl implements LeaveRequestRepository {
  final DioService _dioService;

  LeaveRequestRepositoryImpl(this._dioService);

  @override
  Future<List<AcceptedRequests>?> getLeaveRequests(LeaveRequestPerDayRequest request) async {
    _dioService.setToken("eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJSb2xlSWQiOiIxIiwiVXNlcklkIjoiMTUwMTQwIiwiQ29tcGFueUlkIjoiMzYyNjIiLCJFbXBsb3llZUlkIjoiMTU1NzAyIiwibmJmIjoxNzM4MzY1OTMwLCJleHAiOjE3NDM1NDk5MzAsImlzcyI6ImVub3pvbSIsImF1ZCI6ImVub3pvbSJ9.CnZidMfNJlbuTRRIMPWP-RRIfLj4CURlKkWoH-SyTRc");
    final leaveRequestResponse = await _dioService.post<LeaveRequestPerDayResponse>(
      "Companies/GetCalendarEvents",
      request.toJson(),
      fromJson: (json) => LeaveRequestPerDayResponse.fromJson(json),
    );



    if (leaveRequestResponse != null) {
      LeaveRequestPerDay leaveRequest = leaveRequestResponse.result; // ✅ Now correctly inferred

        return leaveRequest.acceptedRequests;
      }

      return null; // 🔄 Handle unexpected response format

  }

}
