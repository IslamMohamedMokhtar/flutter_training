import 'dart:async';
import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;

import 'dao/leave_request_dao.dart';
import 'entities/leave_request.dart';

part 'app_database.g.dart';

@Database(version: 1, entities: [LeaveRequest])
abstract class AppDatabase extends FloorDatabase {
  LeaveRequestDao get leaveRequestDao;
}
