import 'package:json_annotation/json_annotation.dart';

part 'AcceptedRequests.g.dart';

@JsonSerializable()
class AcceptedRequests {
  @JsonKey(name: 'LeaveTypeColor')
  final String leaveTypeColor;

  @JsonKey(name: 'AllowsNegativeBalance')
  final bool allowsNegativeBalance;

  @JsonKey(name: 'AllowsInfiniteBalance')
  final bool allowsInfiniteBalance;

  @JsonKey(name: 'RequiresDoc')
  final bool requiresDoc;

  @JsonKey(name: 'LeaveRequestID')
  final int leaveRequestID;

  @JsonKey(name: 'LeaveRequestStatusID')
  final int leaveRequestStatusID;

  @JsonKey(name: 'ManagerRejectionReason')
  final String? managerRejectionReason;

  @JsonKey(name: 'EmployeeID')
  final int employeeID;

  @JsonKey(name: 'IsCompOff')
  final bool isCompOff;

  @JsonKey(name: 'NumberOfDays')
  final double numberOfDays;

  @JsonKey(name: 'NumberOfHours')
  final double numberOfHours;

  @JsonKey(name: 'Description')
  final String? description;

  @JsonKey(name: 'FromDate')
  final String fromDate;

  @JsonKey(name: 'ToDate')
  final String toDate;

  @JsonKey(name: 'FromDateFormated')
  final String fromDateFormatted;

  @JsonKey(name: 'ToDateFormated')
  final String toDateFormatted;

  @JsonKey(name: 'Name')
  final String name;

  @JsonKey(name: 'LeaveTypeID')
  final int leaveTypeID;

  @JsonKey(name: 'LeaveTypeName')
  final String leaveTypeName;

  @JsonKey(name: 'ProfilePicture')
  final String? profilePicture;

  @JsonKey(name: 'CreatedAt')
  final String createdAt;

  @JsonKey(name: 'Approver1ID')
  final int? approver1ID;

  @JsonKey(name: 'Approver2ID')
  final int? approver2ID;

  @JsonKey(name: 'ForcedByID')
  final int? forcedByID;

  @JsonKey(name: 'ForcedByName')
  final String? forcedByName;

  @JsonKey(name: 'Approver1Name')
  final String? approver1Name;

  @JsonKey(name: 'Approver2Name')
  final String? approver2Name;

  @JsonKey(name: 'IsHours')
  final bool isHours;

  @JsonKey(name: 'CanDelete')
  final bool canDelete;

  @JsonKey(name: 'CanForce')
  final bool canForce;

  @JsonKey(name: 'CanEdit')
  final bool canEdit;

  @JsonKey(name: 'CanApprove')
  final bool canApprove;

  @JsonKey(name: 'FromHours')
  final String fromHours;

  @JsonKey(name: 'ToHours')
  final String toHours;

  @JsonKey(name: 'DocumentUrl')
  final String? documentUrl;

  @JsonKey(name: 'LeaveRequestStatusName')
  final String? leaveRequestStatusName;

  @JsonKey(name: 'AllowOverridingRules')
  final bool allowOverridingRules;

  @JsonKey(name: 'AllowManageRequests')
  final bool allowManageRequests;

  @JsonKey(name: 'IntervalID')
  final int? intervalID;

  @JsonKey(name: 'Employee')
  final String? employee;

  @JsonKey(name: 'LeaveRequestStatusHistory')
  final List<dynamic> leaveRequestStatusHistory;

  @JsonKey(name: 'IsAutoApproved')
  final bool isAutoApproved;

  @JsonKey(name: 'IsForDeletedEmployee')
  final bool isForDeletedEmployee;

  @JsonKey(name: 'IsStillAvailable')
  final bool isStillAvailable;

  @JsonKey(name: 'RequestedToEdit')
  final bool requestedToEdit;

  @JsonKey(name: 'RequestedToDelete')
  final bool requestedToDelete;

  @JsonKey(name: 'OriginalRequestID')
  final int? originalRequestID;

  @JsonKey(name: 'OriginalRequest')
  final String? originalRequest;

  const AcceptedRequests({
    required this.leaveTypeColor,
    required this.allowsNegativeBalance,
    required this.allowsInfiniteBalance,
    required this.requiresDoc,
    required this.leaveRequestID,
    required this.leaveRequestStatusID,
    this.managerRejectionReason,
    required this.employeeID,
    required this.isCompOff,
    required this.numberOfDays,
    required this.numberOfHours,
    this.description,
    required this.fromDate,
    required this.toDate,
    required this.fromDateFormatted,
    required this.toDateFormatted,
    required this.name,
    required this.leaveTypeID,
    required this.leaveTypeName,
    this.profilePicture,
    required this.createdAt,
    this.approver1ID,
    this.approver2ID,
    this.forcedByID,
    this.forcedByName,
    this.approver1Name,
    this.approver2Name,
    required this.isHours,
    required this.canDelete,
    required this.canForce,
    required this.canEdit,
    required this.canApprove,
    required this.fromHours,
    required this.toHours,
    this.documentUrl,
    this.leaveRequestStatusName,
    required this.allowOverridingRules,
    required this.allowManageRequests,
    this.intervalID,
    this.employee,
    required this.leaveRequestStatusHistory,
    required this.isAutoApproved,
    required this.isForDeletedEmployee,
    required this.isStillAvailable,
    required this.requestedToEdit,
    required this.requestedToDelete,
    this.originalRequestID,
    this.originalRequest,
  });

  factory AcceptedRequests.fromJson(Map<String, dynamic> json) =>
      _$AcceptedRequestsFromJson(json);

  Map<String, dynamic> toJson() => _$AcceptedRequestsToJson(this);
}
