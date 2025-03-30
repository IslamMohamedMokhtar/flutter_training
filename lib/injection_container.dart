import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:training_flutter/blocs/balance_page/balance_page_bloc.dart';
import 'package:training_flutter/blocs/calendarScreen/calendar_screen_bloc.dart';
import 'package:training_flutter/blocs/manage_storage/manage_storage_bloc.dart';
import 'package:training_flutter/blocs/settingScreen/settingScreenBloc.dart';
import 'package:training_flutter/converter/employeeRequestConverter/EmployeeRequestConverter.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepository.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepositoryImpl.dart';
import 'package:training_flutter/data/useCase/leaveRequest/LeaveRequestUseCase.dart';
import 'package:training_flutter/data/useCase/leaveRequest/LeaveRequestUseCaseImpl.dart';
import 'package:training_flutter/service/DioService.dart';
import 'package:training_flutter/utils/share_preferences_helper.dart';

final sl = GetIt.instance; // Service Locator

Future<void> setupLocator() async {
  // Register Dio first
  sl.registerLazySingleton<Dio>(
        () => Dio(
      BaseOptions(
        baseUrl: 'https://core2.day-off.app/Dayoff-v2/api/',
        connectTimeout: const Duration(seconds: 10), // ✅ Correct syntax for Dio v5+
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    ),
  );

  // Register API Service (DioService) and inject the Dio instance
  sl.registerLazySingleton<DioService>(() => DioService(sl<Dio>()));

  // Register Repository
  sl.registerLazySingleton<LeaveRequestRepository>(
        () => LeaveRequestRepositoryImpl(sl<DioService>()),
  );

  // Register Converter
  sl.registerLazySingleton<EmployeeRequestConverter>(
        () => EmployeeRequestConverter(),
  );

  // Register UseCase (Use the interface `LeaveRequestRepository`, not the implementation)
  sl.registerLazySingleton<LeaveRequestUseCase>(
        () => LeaveRequestUseCaseImpl(sl<LeaveRequestRepository>(), sl<EmployeeRequestConverter>()),
  );

  // Register BLoC
  sl.registerFactory(
        () => CalendarScreenBloc(leaveRequestUseCase: sl<LeaveRequestUseCase>()),
  );
  sl.registerLazySingleton(() => SettingScreenBloc());

  // ✅ Fix: Make this function async & await shared preferences before registering
  final sharedPreferences = await SharedPreferences.getInstance();

  // Register SharedPreferences
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Register SharedPreferencesHelper
  sl.registerLazySingleton<SharedPreferencesHelper>(
        () => SharedPreferencesHelper(sharedPreferences),
  );

  sl.registerFactory(
        () => BalancePageBloc(),
  );
  sl.registerFactory(
        () => ManageStorageBloc(),
  );
}
