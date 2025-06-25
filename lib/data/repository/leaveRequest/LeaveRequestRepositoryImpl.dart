import 'package:training_flutter/data/datasources/models/EmployeeRequest/AcceptedRequests.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDay.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayRequest.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepository.dart';
import 'package:training_flutter/utils/http_response_extension.dart';
import '../../../service/api_service.dart';

class LeaveRequestRepositoryImpl implements LeaveRequestRepository {
  final ApiService _ApiService;

  LeaveRequestRepositoryImpl(this._ApiService);

  @override
  Future<List<AcceptedRequests>?> getLeaveRequests(LeaveRequestPerDayRequest request) async {
    final leaveRequestResponse = await _ApiService.getCalendarEvents(request);



    if (leaveRequestResponse.isSuccessful) {
      LeaveRequestPerDay leaveRequest = leaveRequestResponse.data.result;

      return leaveRequest.acceptedRequests;
    }

    return null;

  }

}
