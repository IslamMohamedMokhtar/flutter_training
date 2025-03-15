import 'package:training_flutter/converter/employeeRequestConverter/EmployeeRequestConverter.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/AcceptedRequests.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayRequest.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepository.dart';
import 'package:training_flutter/data/useCase/leaveRequest/LeaveRequestUseCase.dart';
import 'package:training_flutter/model/EmployeeRequestData.dart';

class LeaveRequestUseCaseImpl implements LeaveRequestUseCase {
  final LeaveRequestRepository leaveRequestRepository;
  final EmployeeRequestConverter employeeRequestConverter;
  LeaveRequestUseCaseImpl(this.leaveRequestRepository, this.employeeRequestConverter);

  @override
  Future<List<EmployeeRequestData>?> getLeaveRequests(String day) async {
    LeaveRequestPerDayRequest request = LeaveRequestPerDayRequest(day);
    List<AcceptedRequests>? response = await leaveRequestRepository.getLeaveRequests(request);
    if(response == null) return null;
    return employeeRequestConverter.convertToUiModel(response);
  }
}
