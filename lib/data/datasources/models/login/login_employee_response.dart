class LoginResponse {
  final String? token;
  final Company? company;
  final User? user;

  LoginResponse({
    required this.token,
    required this.company,
    required this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'],
      company: json['company'] != null ? Company.fromJson(json['company']) : null,
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'company': company?.toJson(),
      'user': user?.toJson(),
    };
  }
}

class Company {
  final int? companyID;
  final String? name;
  final int? countryID;
  final bool? isPaid;
  final bool? isSuspend;
  final bool? isSubscribe;
  final bool? isShowPro;
  final double? activeEmployeesNum;
  final int? monthID;
  final bool? importOfficialHolidays;
  final bool? useCustomSmtpSettings;
  final String? subscribeDate;
  final bool? isOfferUsed;
  final bool? useEmployeeJoiningDate;
  final bool? showOnlyApprovedRequests;
  final int? maxActiveEmployees;
  final String? lastStripeCheckedAt;
  final bool? isPrePaid;
  final String? createdAt;
  final String? updatedAt;

  Company({
    this.companyID,
    this.name,
    this.countryID,
    this.isPaid,
    this.isSuspend,
    this.isSubscribe,
    this.isShowPro,
    this.activeEmployeesNum,
    this.monthID,
    this.importOfficialHolidays,
    this.useCustomSmtpSettings,
    this.subscribeDate,
    this.isOfferUsed,
    this.useEmployeeJoiningDate,
    this.showOnlyApprovedRequests,
    this.maxActiveEmployees,
    this.lastStripeCheckedAt,
    this.isPrePaid,
    this.createdAt,
    this.updatedAt,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      companyID: json['CompanyID'],
      name: json['Name'],
      countryID: json['CountryID'],
      isPaid: json['IsPaid'],
      isSuspend: json['IsSuspend'],
      isSubscribe: json['IsSubscribe'],
      isShowPro: json['IsShowPro'],
      activeEmployeesNum: json['ActiveEmployeesNum'],
      monthID: json['MonthID'],
      importOfficialHolidays: json['ImportOfficialHolidays'],
      useCustomSmtpSettings: json['useCustomSmtpSettings'],
      subscribeDate: json['SubscribeDate'],
      isOfferUsed: json['IsOfferUsed'],
      useEmployeeJoiningDate: json['UseEmployeeJoiningDate'],
      showOnlyApprovedRequests: json['ShowOnlyApprovedRequests'],
      maxActiveEmployees: json['MaxActiveEmployees'],
      lastStripeCheckedAt: json['LastStripeCheckedAt'],
      isPrePaid: json['isPrePaid'],
      createdAt: json['CreatedAt'],
      updatedAt: json['UpdatedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'CompanyID': companyID,
      'Name': name,
      'CountryID': countryID,
      'IsPaid': isPaid,
      'IsSuspend': isSuspend,
      'IsSubscribe': isSubscribe,
      'IsShowPro': isShowPro,
      'ActiveEmployeesNum': activeEmployeesNum,
      'MonthID': monthID,
      'ImportOfficialHolidays': importOfficialHolidays,
      'useCustomSmtpSettings': useCustomSmtpSettings,
      'SubscribeDate': subscribeDate,
      'IsOfferUsed': isOfferUsed,
      'UseEmployeeJoiningDate': useEmployeeJoiningDate,
      'ShowOnlyApprovedRequests': showOnlyApprovedRequests,
      'MaxActiveEmployees': maxActiveEmployees,
      'LastStripeCheckedAt': lastStripeCheckedAt,
      'isPrePaid': isPrePaid,
      'CreatedAt': createdAt,
      'UpdatedAt': updatedAt,
    };
  }
}

class User {
  final int? userID;
  final String? email;
  final String? username;
  final int? roleID;
  final bool? isMainHr;
  final bool? isLogin;
  final bool? isResetPassword;
  final String? lastInvitedDate;
  final String? lastLoggedInDate;
  final int? employeeID;
  final int? locationID;
  final String? amplitudeID;

  User({
    this.userID,
    this.email,
    this.username,
    this.roleID,
    this.isMainHr,
    this.isLogin,
    this.isResetPassword,
    this.lastInvitedDate,
    this.lastLoggedInDate,
    this.employeeID,
    this.locationID,
    this.amplitudeID,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userID: json['UserID'],
      email: json['Email'],
      username: json['Username'],
      roleID: json['RoleID'],
      isMainHr: json['IsMainHr'],
      isLogin: json['IsLogin'],
      isResetPassword: json['IsResetPassword'],
      lastInvitedDate: json['LastInvitedDate'],
      lastLoggedInDate: json['LastLoggedInDate'],
      employeeID: json['EmployeeID'],
      locationID: json['LocationID'],
      amplitudeID: json['AmplitudeID'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'UserID': userID,
      'Email': email,
      'Username': username,
      'RoleID': roleID,
      'IsMainHr': isMainHr,
      'IsLogin': isLogin,
      'IsResetPassword': isResetPassword,
      'LastInvitedDate': lastInvitedDate,
      'LastLoggedInDate': lastLoggedInDate,
      'EmployeeID': employeeID,
      'LocationID': locationID,
      'AmplitudeID': amplitudeID,
    };
  }
}
