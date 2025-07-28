import 'dart:ui';

import 'package:training_flutter/data/datasources/models/EmployeeRequest/AcceptedRequests.dart';
import 'package:training_flutter/model/EmployeeRequestData.dart';

class EmployeeRequestConverter {
  List<EmployeeRequestData> convertToUiModel(List<AcceptedRequests> listAcceptedRequests) {
    return listAcceptedRequests.map((leaveRequest) {
      return EmployeeRequestData(leaveRequest.leaveTypeName,  leaveRequest.leaveTypeName, leaveRequest.leaveTypeName, leaveRequest.profilePicture, hexToColor(leaveRequest.leaveTypeColor));
    }).toList();
  }
}
Color? hexToColor(String? hex) {
  if (hex == null || hex.isEmpty) return null;
  hex = hex.replaceFirst('#', '');
  if (hex.length == 6) {
    hex = 'FF$hex';
  }
  if (hex.length != 8) return null;
  return Color(int.parse(hex, radix: 16));
}

