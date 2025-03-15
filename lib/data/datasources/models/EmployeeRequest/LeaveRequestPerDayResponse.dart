import 'package:training_flutter/data/datasources/models/BaseResponseModel.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDay.dart';

class LeaveRequestPerDayResponse extends BaseResponseModel<LeaveRequestPerDay> {
  LeaveRequestPerDayResponse(super.result);

  // JSON Factory Constructor
  factory LeaveRequestPerDayResponse.fromJson(Map<String, dynamic> json) {
    return LeaveRequestPerDayResponse(
      LeaveRequestPerDay.fromJson(json['Results']),
    );
  }
}
