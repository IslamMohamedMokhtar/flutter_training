import 'package:training_flutter/data/datasources/models/EmployeeRequest/AcceptedRequests.dart';
import 'package:training_flutter/model/EmployeeRequestData.dart';

class EmployeeRequestConverter {
  List<EmployeeRequestData> convertToUiModel(List<AcceptedRequests> listAcceptedRequests) {
    return listAcceptedRequests.map((leaveRequest) {
      return EmployeeRequestData(leaveRequest.leaveTypeName,  leaveRequest.leaveTypeName, leaveRequest.leaveTypeName, leaveRequest.profilePicture);
    }).toList();
  }
}
