import 'package:training_flutter/data/datasources/models/EmployeeRequest/AcceptedRequests.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDay.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayRequest.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayResponse.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepository.dart';
import 'package:training_flutter/service/DioService.dart';
import 'package:training_flutter/utils/share_preferences_helper.dart';

class LeaveRequestRepositoryImpl implements LeaveRequestRepository {
  final DioService _dioService;
  final SharedPreferencesHelper _sharedPreferencesHelper;

  LeaveRequestRepositoryImpl(this._dioService, this._sharedPreferencesHelper);

  @override
  Future<List<AcceptedRequests>?> getLeaveRequests(LeaveRequestPerDayRequest request) async {
    _dioService.setToken(_sharedPreferencesHelper.getToken()??"");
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
