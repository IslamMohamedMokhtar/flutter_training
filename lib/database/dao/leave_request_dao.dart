import 'package:floor/floor.dart';
import 'package:training_flutter/database/entities/leave_request.dart';

@dao
abstract class LeaveRequestDao {
  @Query('SELECT * FROM LeaveRequest')
  Future<List<LeaveRequest>?> findAll();

  @Query('SELECT * FROM LeaveRequest WHERE :date between fromDate and toDate')
  Future<List<LeaveRequest>?> findByDate(String date);

  @insert
  Future<void> insertLeaveRequest(LeaveRequest person);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertLeaveRequests(List<LeaveRequest> requests);
}
