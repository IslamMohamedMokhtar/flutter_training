import 'package:intl/intl.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/AcceptedRequests.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDay.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayRequest.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepository.dart';
import 'package:training_flutter/database/dao/leave_request_dao.dart';
import 'package:training_flutter/database/entities/leave_request.dart';
import 'package:training_flutter/utils/http_response_extension.dart';
import '../../../service/api_service.dart';

class LeaveRequestRepositoryImpl implements LeaveRequestRepository {
  final ApiService _ApiService;
  final LeaveRequestDao _Dao;

  LeaveRequestRepositoryImpl(this._ApiService, this._Dao);

  @override
  Future<List<AcceptedRequests>?> getLeaveRequests(
    LeaveRequestPerDayRequest request,
  ) async {
    final leaveRequestResponse = await _ApiService.getCalendarEvents(request);

    if (leaveRequestResponse.isSuccessful) {
      LeaveRequestPerDay leaveRequest = leaveRequestResponse.data.result;
      await _Dao.insertLeaveRequests(
        leaveRequest.acceptedRequests.map((e) => modelToDao(e)).toList(),
      );
      return await getAllLeaveRequests(request.date);
    }

    return null;
  }

  Future<List<AcceptedRequests>?> getAllLeaveRequests(String date) async {
    DateFormat inputFormat = DateFormat('M/d/yyyy');
    DateFormat outputFormat = DateFormat("yyyy-MM-dd'T'HH:mm:ss");

    // Parse and format
    DateTime parsedDate = inputFormat.parse(date);
    String isoFormattedDate = outputFormat.format(parsedDate);
    final response = await _Dao.findByDate(isoFormattedDate);
    if (response != null) {
      return response.map((e) => daoToModel(e)).toList();
    }
    return null;
  }

  AcceptedRequests daoToModel(LeaveRequest leaveRequest) {
    return AcceptedRequests(
      leaveTypeColor: leaveRequest.leaveTypeColor ?? "",
      allowsNegativeBalance: leaveRequest.allowsNegativeBalance ?? false,
      allowsInfiniteBalance: leaveRequest.allowsInfiniteBalance ?? false,
      requiresDoc: leaveRequest.requiresDoc ?? false,
      leaveRequestID: leaveRequest.leaveRequestID,
      leaveRequestStatusID: leaveRequest.leaveRequestStatusID ?? 0,
      managerRejectionReason: leaveRequest.managerRejectionReason ?? "",
      employeeID: leaveRequest.employeeID ?? 0,
      isCompOff: leaveRequest.isCompOff ?? false,
      numberOfDays: leaveRequest.numberOfDays ?? 0,
      numberOfHours: leaveRequest.numberOfHours ?? 0,
      description: leaveRequest.description ?? "",
      fromDate: leaveRequest.fromDate ?? "",
      toDate: leaveRequest.toDate ?? "",
      fromDateFormatted: leaveRequest.fromDateFormatted ?? "",
      toDateFormatted: leaveRequest.toDateFormatted ?? "",
      name: leaveRequest.name ?? "",
      leaveTypeID: leaveRequest.leaveTypeID ?? 0,
      leaveTypeName: leaveRequest.leaveTypeName ?? "",
      profilePicture: leaveRequest.profilePicture ?? "",
      createdAt: leaveRequest.createdAt ?? "",
      approver1ID: leaveRequest.approver1ID ?? 0,
      approver2ID: leaveRequest.approver2ID ?? 0,
      forcedByID: leaveRequest.forcedByID ?? 0,
      forcedByName: leaveRequest.forcedByName ?? "",
      approver1Name: leaveRequest.approver1Name ?? "",
      approver2Name: leaveRequest.approver2Name ?? "",
      isHours: leaveRequest.isHours ?? false,
      canDelete: leaveRequest.canDelete ?? false,
      canForce: leaveRequest.canForce ?? false,
      canEdit: leaveRequest.canEdit ?? false,
      canApprove: leaveRequest.canApprove ?? false,
      fromHours: leaveRequest.fromHours ?? "",
      toHours: leaveRequest.toHours ?? "",
      documentUrl: leaveRequest.documentUrl ?? "",
      leaveRequestStatusName: leaveRequest.leaveRequestStatusName ?? "",
      allowOverridingRules: leaveRequest.allowOverridingRules ?? false,
      allowManageRequests: leaveRequest.allowManageRequests ?? false,
      intervalID: leaveRequest.intervalID ?? 0,
      employee: leaveRequest.employee ?? "",
      isAutoApproved: leaveRequest.isAutoApproved ?? false,
      isForDeletedEmployee: leaveRequest.isForDeletedEmployee ?? false,
      isStillAvailable: leaveRequest.isStillAvailable ?? false,
      requestedToEdit: leaveRequest.requestedToEdit ?? false,
      requestedToDelete: leaveRequest.requestedToDelete ?? false,
      originalRequestID: leaveRequest.originalRequestID ?? 0,
      originalRequest: leaveRequest.originalRequest ?? "",
      leaveRequestStatusHistory: [],
    );
  }

  LeaveRequest modelToDao(AcceptedRequests request) {
    return LeaveRequest(
      leaveRequestID: request.leaveRequestID,
      leaveTypeColor: request.leaveTypeColor,
      allowsNegativeBalance: request.allowsNegativeBalance,
      allowsInfiniteBalance: request.allowsInfiniteBalance,
      requiresDoc: request.requiresDoc,
      leaveRequestStatusID: request.leaveRequestStatusID,
      managerRejectionReason: request.managerRejectionReason,
      employeeID: request.employeeID,
      isCompOff: request.isCompOff,
      numberOfDays: request.numberOfDays,
      numberOfHours: request.numberOfHours,
      description: request.description,
      fromDate: request.fromDate,
      toDate: request.toDate,
      fromDateFormatted: request.fromDateFormatted,
      toDateFormatted: request.toDateFormatted,
      name: request.name,
      leaveTypeID: request.leaveTypeID,
      leaveTypeName: request.leaveTypeName,
      profilePicture: request.profilePicture,
      createdAt: request.createdAt,
      approver1ID: request.approver1ID,
      approver2ID: request.approver2ID,
      forcedByID: request.forcedByID,
      forcedByName: request.forcedByName,
      approver1Name: request.approver1Name,
      approver2Name: request.approver2Name,
      isHours: request.isHours,
      canDelete: request.canDelete,
      canForce: request.canForce,
      canEdit: request.canEdit,
      canApprove: request.canApprove,
      fromHours: request.fromHours,
      toHours: request.toHours,
      documentUrl: request.documentUrl,
      leaveRequestStatusName: request.leaveRequestStatusName,
      allowOverridingRules: request.allowOverridingRules,
      allowManageRequests: request.allowManageRequests,
      intervalID: request.intervalID,
      employee: request.employee,
      isAutoApproved: request.isAutoApproved,
      isForDeletedEmployee: request.isForDeletedEmployee,
      isStillAvailable: request.isStillAvailable,
      requestedToEdit: request.requestedToEdit,
      requestedToDelete: request.requestedToDelete,
      originalRequestID: request.originalRequestID,
      originalRequest: request.originalRequest,
    );
  }
}
