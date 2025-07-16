import 'package:floor/floor.dart';

@entity
class LeaveRequest {
  @PrimaryKey()
  final int leaveRequestID;

  final String? leaveTypeColor;
  final bool? allowsNegativeBalance;
  final bool? allowsInfiniteBalance;
  final bool? requiresDoc;
  final int? leaveRequestStatusID;
  final String? managerRejectionReason;
  final int? employeeID;
  final bool? isCompOff;
  final double? numberOfDays;
  final double? numberOfHours;
  final String? description;
  final String? fromDate;
  final String? toDate;
  final String? fromDateFormatted;
  final String? toDateFormatted;
  final String? name;
  final int? leaveTypeID;
  final String? leaveTypeName;
  final String? profilePicture;
  final String? createdAt;
  final int? approver1ID;
  final int? approver2ID;
  final int? forcedByID;
  final String? forcedByName;
  final String? approver1Name;
  final String? approver2Name;
  final bool? isHours;
  final bool? canDelete;
  final bool? canForce;
  final bool? canEdit;
  final bool? canApprove;
  final String? fromHours;
  final String? toHours;
  final String? documentUrl;
  final String? leaveRequestStatusName;
  final bool? allowOverridingRules;
  final bool? allowManageRequests;
  final int? intervalID;
  final String? employee;
  final bool? isAutoApproved;
  final bool? isForDeletedEmployee;
  final bool? isStillAvailable;
  final bool? requestedToEdit;
  final bool? requestedToDelete;
  final int? originalRequestID;
  final String? originalRequest;

  LeaveRequest({
    required this.leaveRequestID,
    this.leaveTypeColor,
    this.allowsNegativeBalance,
    this.allowsInfiniteBalance,
    this.requiresDoc,
    this.leaveRequestStatusID,
    this.managerRejectionReason,
    this.employeeID,
    this.isCompOff,
    this.numberOfDays,
    this.numberOfHours,
    this.description,
    this.fromDate,
    this.toDate,
    this.fromDateFormatted,
    this.toDateFormatted,
    this.name,
    this.leaveTypeID,
    this.leaveTypeName,
    this.profilePicture,
    this.createdAt,
    this.approver1ID,
    this.approver2ID,
    this.forcedByID,
    this.forcedByName,
    this.approver1Name,
    this.approver2Name,
    this.isHours,
    this.canDelete,
    this.canForce,
    this.canEdit,
    this.canApprove,
    this.fromHours,
    this.toHours,
    this.documentUrl,
    this.leaveRequestStatusName,
    this.allowOverridingRules,
    this.allowManageRequests,
    this.intervalID,
    this.employee,
    this.isAutoApproved,
    this.isForDeletedEmployee,
    this.isStillAvailable,
    this.requestedToEdit,
    this.requestedToDelete,
    this.originalRequestID,
    this.originalRequest,
  });
}
