class AcceptedRequests {
  final String leaveTypeColor;
  final bool allowsNegativeBalance;
  final bool allowsInfiniteBalance;
  final bool requiresDoc;
  final int leaveRequestID;
  final int leaveRequestStatusID;
  final String? managerRejectionReason;
  final int employeeID;
  final bool isCompOff;
  final double numberOfDays;
  final double numberOfHours;
  final String? description;
  final String fromDate;
  final String toDate;
  final String fromDateFormatted;
  final String toDateFormatted;
  final String name;
  final int leaveTypeID;
  final String leaveTypeName;
  final String? profilePicture;
  final String createdAt;
  final int? approver1ID;
  final int? approver2ID;
  final int? forcedByID;
  final String? forcedByName;
  final String? approver1Name;
  final String? approver2Name;
  final bool isHours;
  final bool canDelete;
  final bool canForce;
  final bool canEdit;
  final bool canApprove;
  final String fromHours;
  final String toHours;
  final String? documentUrl;
  final String? leaveRequestStatusName;
  final bool allowOverridingRules;
  final bool allowManageRequests;
  final int? intervalID;
  final String? employee;
  final List<dynamic> leaveRequestStatusHistory;
  final bool isAutoApproved;
  final bool isForDeletedEmployee;
  final bool isStillAvailable;
  final bool requestedToEdit;
  final bool requestedToDelete;
  final int? originalRequestID;
  final String? originalRequest;

  AcceptedRequests({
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

  // Factory method to create an instance from JSON
  factory AcceptedRequests.fromJson(Map<String, dynamic> json) {
    return AcceptedRequests(
      leaveTypeColor: json['LeaveTypeColor'],
      allowsNegativeBalance: json['AllowsNegativeBalance'],
      allowsInfiniteBalance: json['AllowsInfiniteBalance'],
      requiresDoc: json['RequiresDoc'],
      leaveRequestID: json['LeaveRequestID'],
      leaveRequestStatusID: json['LeaveRequestStatusID'],
      managerRejectionReason: json['ManagerRejectionReason'],
      employeeID: json['EmployeeID'],
      isCompOff: json['IsCompOff'],
      numberOfDays: json['NumberOfDays'].toDouble(),
      numberOfHours: json['NumberOfHours'].toDouble(),
      description: json['Description'],
      fromDate: json['FromDate'],
      toDate: json['ToDate'],
      fromDateFormatted: json['FromDateFormated'],
      toDateFormatted: json['ToDateFormated'],
      name: json['Name'],
      leaveTypeID: json['LeaveTypeID'],
      leaveTypeName: json['LeaveTypeName'],
      profilePicture: json['ProfilePicture'],
      createdAt: json['CreatedAt'],
      approver1ID: json['Approver1ID'],
      approver2ID: json['Approver2ID'],
      forcedByID: json['ForcedByID'],
      forcedByName: json['ForcedByName'],
      approver1Name: json['Approver1Name'],
      approver2Name: json['Approver2Name'],
      isHours: json['IsHours'],
      canDelete: json['CanDelete'],
      canForce: json['CanForce'],
      canEdit: json['CanEdit'],
      canApprove: json['CanApprove'],
      fromHours: json['FromHours'],
      toHours: json['ToHours'],
      documentUrl: json['DocumentUrl'],
      leaveRequestStatusName: json['LeaveRequestStatusName'],
      allowOverridingRules: json['AllowOverridingRules'],
      allowManageRequests: json['AllowManageRequests'],
      intervalID: json['IntervalID'],
      employee: json['Employee'],
      leaveRequestStatusHistory: List<dynamic>.from(json['LeaveRequestStatusHistory'] ?? []),
      isAutoApproved: json['IsAutoApproved'],
      isForDeletedEmployee: json['IsForDeletedEmployee'],
      isStillAvailable: json['IsStillAvailable'],
      requestedToEdit: json['RequestedToEdit'],
      requestedToDelete: json['RequestedToDelete'],
      originalRequestID: json['OriginalRequestID'],
      originalRequest: json['OriginalRequest'],
    );
  }

  // Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      'LeaveTypeColor': leaveTypeColor,
      'AllowsNegativeBalance': allowsNegativeBalance,
      'AllowsInfiniteBalance': allowsInfiniteBalance,
      'RequiresDoc': requiresDoc,
      'LeaveRequestID': leaveRequestID,
      'LeaveRequestStatusID': leaveRequestStatusID,
      'ManagerRejectionReason': managerRejectionReason,
      'EmployeeID': employeeID,
      'IsCompOff': isCompOff,
      'NumberOfDays': numberOfDays,
      'NumberOfHours': numberOfHours,
      'Description': description,
      'FromDate': fromDate,
      'ToDate': toDate,
      'FromDateFormated': fromDateFormatted,
      'ToDateFormated': toDateFormatted,
      'Name': name,
      'LeaveTypeID': leaveTypeID,
      'LeaveTypeName': leaveTypeName,
      'ProfilePicture': profilePicture,
      'CreatedAt': createdAt,
      'Approver1ID': approver1ID,
      'Approver2ID': approver2ID,
      'ForcedByID': forcedByID,
      'ForcedByName': forcedByName,
      'Approver1Name': approver1Name,
      'Approver2Name': approver2Name,
      'IsHours': isHours,
      'CanDelete': canDelete,
      'CanForce': canForce,
      'CanEdit': canEdit,
      'CanApprove': canApprove,
      'FromHours': fromHours,
      'ToHours': toHours,
      'DocumentUrl': documentUrl,
      'LeaveRequestStatusName': leaveRequestStatusName,
      'AllowOverridingRules': allowOverridingRules,
      'AllowManageRequests': allowManageRequests,
      'IntervalID': intervalID,
      'Employee': employee,
      'LeaveRequestStatusHistory': leaveRequestStatusHistory,
      'IsAutoApproved': isAutoApproved,
      'IsForDeletedEmployee': isForDeletedEmployee,
      'IsStillAvailable': isStillAvailable,
      'RequestedToEdit': requestedToEdit,
      'RequestedToDelete': requestedToDelete,
      'OriginalRequestID': originalRequestID,
      'OriginalRequest': originalRequest,
    };
  }
}