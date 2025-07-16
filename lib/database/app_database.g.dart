// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  LeaveRequestDao? _leaveRequestDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `LeaveRequest` (`leaveRequestID` INTEGER NOT NULL, `leaveTypeColor` TEXT, `allowsNegativeBalance` INTEGER, `allowsInfiniteBalance` INTEGER, `requiresDoc` INTEGER, `leaveRequestStatusID` INTEGER, `managerRejectionReason` TEXT, `employeeID` INTEGER, `isCompOff` INTEGER, `numberOfDays` REAL, `numberOfHours` REAL, `description` TEXT, `fromDate` TEXT, `toDate` TEXT, `fromDateFormatted` TEXT, `toDateFormatted` TEXT, `name` TEXT, `leaveTypeID` INTEGER, `leaveTypeName` TEXT, `profilePicture` TEXT, `createdAt` TEXT, `approver1ID` INTEGER, `approver2ID` INTEGER, `forcedByID` INTEGER, `forcedByName` TEXT, `approver1Name` TEXT, `approver2Name` TEXT, `isHours` INTEGER, `canDelete` INTEGER, `canForce` INTEGER, `canEdit` INTEGER, `canApprove` INTEGER, `fromHours` TEXT, `toHours` TEXT, `documentUrl` TEXT, `leaveRequestStatusName` TEXT, `allowOverridingRules` INTEGER, `allowManageRequests` INTEGER, `intervalID` INTEGER, `employee` TEXT, `isAutoApproved` INTEGER, `isForDeletedEmployee` INTEGER, `isStillAvailable` INTEGER, `requestedToEdit` INTEGER, `requestedToDelete` INTEGER, `originalRequestID` INTEGER, `originalRequest` TEXT, PRIMARY KEY (`leaveRequestID`))');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  LeaveRequestDao get leaveRequestDao {
    return _leaveRequestDaoInstance ??=
        _$LeaveRequestDao(database, changeListener);
  }
}

class _$LeaveRequestDao extends LeaveRequestDao {
  _$LeaveRequestDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _leaveRequestInsertionAdapter = InsertionAdapter(
            database,
            'LeaveRequest',
            (LeaveRequest item) => <String, Object?>{
                  'leaveRequestID': item.leaveRequestID,
                  'leaveTypeColor': item.leaveTypeColor,
                  'allowsNegativeBalance': item.allowsNegativeBalance == null
                      ? null
                      : (item.allowsNegativeBalance! ? 1 : 0),
                  'allowsInfiniteBalance': item.allowsInfiniteBalance == null
                      ? null
                      : (item.allowsInfiniteBalance! ? 1 : 0),
                  'requiresDoc': item.requiresDoc == null
                      ? null
                      : (item.requiresDoc! ? 1 : 0),
                  'leaveRequestStatusID': item.leaveRequestStatusID,
                  'managerRejectionReason': item.managerRejectionReason,
                  'employeeID': item.employeeID,
                  'isCompOff':
                      item.isCompOff == null ? null : (item.isCompOff! ? 1 : 0),
                  'numberOfDays': item.numberOfDays,
                  'numberOfHours': item.numberOfHours,
                  'description': item.description,
                  'fromDate': item.fromDate,
                  'toDate': item.toDate,
                  'fromDateFormatted': item.fromDateFormatted,
                  'toDateFormatted': item.toDateFormatted,
                  'name': item.name,
                  'leaveTypeID': item.leaveTypeID,
                  'leaveTypeName': item.leaveTypeName,
                  'profilePicture': item.profilePicture,
                  'createdAt': item.createdAt,
                  'approver1ID': item.approver1ID,
                  'approver2ID': item.approver2ID,
                  'forcedByID': item.forcedByID,
                  'forcedByName': item.forcedByName,
                  'approver1Name': item.approver1Name,
                  'approver2Name': item.approver2Name,
                  'isHours':
                      item.isHours == null ? null : (item.isHours! ? 1 : 0),
                  'canDelete':
                      item.canDelete == null ? null : (item.canDelete! ? 1 : 0),
                  'canForce':
                      item.canForce == null ? null : (item.canForce! ? 1 : 0),
                  'canEdit':
                      item.canEdit == null ? null : (item.canEdit! ? 1 : 0),
                  'canApprove': item.canApprove == null
                      ? null
                      : (item.canApprove! ? 1 : 0),
                  'fromHours': item.fromHours,
                  'toHours': item.toHours,
                  'documentUrl': item.documentUrl,
                  'leaveRequestStatusName': item.leaveRequestStatusName,
                  'allowOverridingRules': item.allowOverridingRules == null
                      ? null
                      : (item.allowOverridingRules! ? 1 : 0),
                  'allowManageRequests': item.allowManageRequests == null
                      ? null
                      : (item.allowManageRequests! ? 1 : 0),
                  'intervalID': item.intervalID,
                  'employee': item.employee,
                  'isAutoApproved': item.isAutoApproved == null
                      ? null
                      : (item.isAutoApproved! ? 1 : 0),
                  'isForDeletedEmployee': item.isForDeletedEmployee == null
                      ? null
                      : (item.isForDeletedEmployee! ? 1 : 0),
                  'isStillAvailable': item.isStillAvailable == null
                      ? null
                      : (item.isStillAvailable! ? 1 : 0),
                  'requestedToEdit': item.requestedToEdit == null
                      ? null
                      : (item.requestedToEdit! ? 1 : 0),
                  'requestedToDelete': item.requestedToDelete == null
                      ? null
                      : (item.requestedToDelete! ? 1 : 0),
                  'originalRequestID': item.originalRequestID,
                  'originalRequest': item.originalRequest
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<LeaveRequest> _leaveRequestInsertionAdapter;

  @override
  Future<List<LeaveRequest>?> findAll() async {
    return _queryAdapter.queryList('SELECT * FROM LeaveRequest',
        mapper: (Map<String, Object?> row) => LeaveRequest(
            leaveRequestID: row['leaveRequestID'] as int,
            leaveTypeColor: row['leaveTypeColor'] as String?,
            allowsNegativeBalance: row['allowsNegativeBalance'] == null
                ? null
                : (row['allowsNegativeBalance'] as int) != 0,
            allowsInfiniteBalance: row['allowsInfiniteBalance'] == null
                ? null
                : (row['allowsInfiniteBalance'] as int) != 0,
            requiresDoc: row['requiresDoc'] == null
                ? null
                : (row['requiresDoc'] as int) != 0,
            leaveRequestStatusID: row['leaveRequestStatusID'] as int?,
            managerRejectionReason: row['managerRejectionReason'] as String?,
            employeeID: row['employeeID'] as int?,
            isCompOff: row['isCompOff'] == null
                ? null
                : (row['isCompOff'] as int) != 0,
            numberOfDays: row['numberOfDays'] as double?,
            numberOfHours: row['numberOfHours'] as double?,
            description: row['description'] as String?,
            fromDate: row['fromDate'] as String?,
            toDate: row['toDate'] as String?,
            fromDateFormatted: row['fromDateFormatted'] as String?,
            toDateFormatted: row['toDateFormatted'] as String?,
            name: row['name'] as String?,
            leaveTypeID: row['leaveTypeID'] as int?,
            leaveTypeName: row['leaveTypeName'] as String?,
            profilePicture: row['profilePicture'] as String?,
            createdAt: row['createdAt'] as String?,
            approver1ID: row['approver1ID'] as int?,
            approver2ID: row['approver2ID'] as int?,
            forcedByID: row['forcedByID'] as int?,
            forcedByName: row['forcedByName'] as String?,
            approver1Name: row['approver1Name'] as String?,
            approver2Name: row['approver2Name'] as String?,
            isHours:
                row['isHours'] == null ? null : (row['isHours'] as int) != 0,
            canDelete: row['canDelete'] == null
                ? null
                : (row['canDelete'] as int) != 0,
            canForce:
                row['canForce'] == null ? null : (row['canForce'] as int) != 0,
            canEdit:
                row['canEdit'] == null ? null : (row['canEdit'] as int) != 0,
            canApprove: row['canApprove'] == null
                ? null
                : (row['canApprove'] as int) != 0,
            fromHours: row['fromHours'] as String?,
            toHours: row['toHours'] as String?,
            documentUrl: row['documentUrl'] as String?,
            leaveRequestStatusName: row['leaveRequestStatusName'] as String?,
            allowOverridingRules: row['allowOverridingRules'] == null
                ? null
                : (row['allowOverridingRules'] as int) != 0,
            allowManageRequests: row['allowManageRequests'] == null
                ? null
                : (row['allowManageRequests'] as int) != 0,
            intervalID: row['intervalID'] as int?,
            employee: row['employee'] as String?,
            isAutoApproved: row['isAutoApproved'] == null
                ? null
                : (row['isAutoApproved'] as int) != 0,
            isForDeletedEmployee: row['isForDeletedEmployee'] == null
                ? null
                : (row['isForDeletedEmployee'] as int) != 0,
            isStillAvailable: row['isStillAvailable'] == null
                ? null
                : (row['isStillAvailable'] as int) != 0,
            requestedToEdit: row['requestedToEdit'] == null
                ? null
                : (row['requestedToEdit'] as int) != 0,
            requestedToDelete: row['requestedToDelete'] == null
                ? null
                : (row['requestedToDelete'] as int) != 0,
            originalRequestID: row['originalRequestID'] as int?,
            originalRequest: row['originalRequest'] as String?));
  }

  @override
  Future<List<LeaveRequest>?> findByDate(String date) async {
    return _queryAdapter.queryList(
        'SELECT * FROM LeaveRequest WHERE ?1 between fromDate and toDate',
        mapper: (Map<String, Object?> row) => LeaveRequest(
            leaveRequestID: row['leaveRequestID'] as int,
            leaveTypeColor: row['leaveTypeColor'] as String?,
            allowsNegativeBalance: row['allowsNegativeBalance'] == null
                ? null
                : (row['allowsNegativeBalance'] as int) != 0,
            allowsInfiniteBalance: row['allowsInfiniteBalance'] == null
                ? null
                : (row['allowsInfiniteBalance'] as int) != 0,
            requiresDoc: row['requiresDoc'] == null
                ? null
                : (row['requiresDoc'] as int) != 0,
            leaveRequestStatusID: row['leaveRequestStatusID'] as int?,
            managerRejectionReason: row['managerRejectionReason'] as String?,
            employeeID: row['employeeID'] as int?,
            isCompOff: row['isCompOff'] == null
                ? null
                : (row['isCompOff'] as int) != 0,
            numberOfDays: row['numberOfDays'] as double?,
            numberOfHours: row['numberOfHours'] as double?,
            description: row['description'] as String?,
            fromDate: row['fromDate'] as String?,
            toDate: row['toDate'] as String?,
            fromDateFormatted: row['fromDateFormatted'] as String?,
            toDateFormatted: row['toDateFormatted'] as String?,
            name: row['name'] as String?,
            leaveTypeID: row['leaveTypeID'] as int?,
            leaveTypeName: row['leaveTypeName'] as String?,
            profilePicture: row['profilePicture'] as String?,
            createdAt: row['createdAt'] as String?,
            approver1ID: row['approver1ID'] as int?,
            approver2ID: row['approver2ID'] as int?,
            forcedByID: row['forcedByID'] as int?,
            forcedByName: row['forcedByName'] as String?,
            approver1Name: row['approver1Name'] as String?,
            approver2Name: row['approver2Name'] as String?,
            isHours:
                row['isHours'] == null ? null : (row['isHours'] as int) != 0,
            canDelete: row['canDelete'] == null
                ? null
                : (row['canDelete'] as int) != 0,
            canForce:
                row['canForce'] == null ? null : (row['canForce'] as int) != 0,
            canEdit:
                row['canEdit'] == null ? null : (row['canEdit'] as int) != 0,
            canApprove: row['canApprove'] == null
                ? null
                : (row['canApprove'] as int) != 0,
            fromHours: row['fromHours'] as String?,
            toHours: row['toHours'] as String?,
            documentUrl: row['documentUrl'] as String?,
            leaveRequestStatusName: row['leaveRequestStatusName'] as String?,
            allowOverridingRules: row['allowOverridingRules'] == null
                ? null
                : (row['allowOverridingRules'] as int) != 0,
            allowManageRequests: row['allowManageRequests'] == null
                ? null
                : (row['allowManageRequests'] as int) != 0,
            intervalID: row['intervalID'] as int?,
            employee: row['employee'] as String?,
            isAutoApproved: row['isAutoApproved'] == null
                ? null
                : (row['isAutoApproved'] as int) != 0,
            isForDeletedEmployee: row['isForDeletedEmployee'] == null
                ? null
                : (row['isForDeletedEmployee'] as int) != 0,
            isStillAvailable: row['isStillAvailable'] == null
                ? null
                : (row['isStillAvailable'] as int) != 0,
            requestedToEdit: row['requestedToEdit'] == null
                ? null
                : (row['requestedToEdit'] as int) != 0,
            requestedToDelete: row['requestedToDelete'] == null
                ? null
                : (row['requestedToDelete'] as int) != 0,
            originalRequestID: row['originalRequestID'] as int?,
            originalRequest: row['originalRequest'] as String?),
        arguments: [date]);
  }

  @override
  Future<void> insertLeaveRequest(LeaveRequest person) async {
    await _leaveRequestInsertionAdapter.insert(
        person, OnConflictStrategy.abort);
  }

  @override
  Future<void> insertLeaveRequests(List<LeaveRequest> requests) async {
    await _leaveRequestInsertionAdapter.insertList(
        requests, OnConflictStrategy.replace);
  }
}
