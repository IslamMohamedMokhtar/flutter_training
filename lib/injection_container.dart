import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:training_flutter/blocs/balance_page/balance_page_bloc.dart';
import 'package:training_flutter/blocs/calendarScreen/calendar_screen_bloc.dart';
import 'package:training_flutter/blocs/login_scren/login_bloc.dart';
import 'package:training_flutter/blocs/manage_storage/manage_storage_bloc.dart';
import 'package:training_flutter/blocs/settingScreen/settingScreenBloc.dart';
import 'package:training_flutter/converter/employeeRequestConverter/EmployeeRequestConverter.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepository.dart';
import 'package:training_flutter/data/repository/leaveRequest/LeaveRequestRepositoryImpl.dart';
import 'package:training_flutter/data/repository/login/login_repository.dart';
import 'package:training_flutter/data/repository/login/login_repository_impl.dart';
import 'package:training_flutter/data/useCase/leaveRequest/LeaveRequestUseCase.dart';
import 'package:training_flutter/data/useCase/leaveRequest/LeaveRequestUseCaseImpl.dart';
import 'package:training_flutter/database/app_database.dart';
import 'package:training_flutter/service/DioService.dart';
import 'package:training_flutter/service/api_service.dart';
import 'package:training_flutter/utils/share_preferences_helper.dart';

import 'data/useCase/Login/login_use_case.dart';
import 'data/useCase/Login/login_use_case_impl.dart';

final sl = GetIt.instance; // Service Locator

Future<void> setupLocator() async {
  // Register Dio first

  // ✅ Fix: Make this function async & await shared preferences before registering
  final sharedPreferences = await SharedPreferences.getInstance();

  final database = await $FloorAppDatabase
      .databaseBuilder('app_database.db')
      .build();

  sl.registerSingleton<AppDatabase>(database);

  sl.registerSingleton(database.leaveRequestDao);

  // Register SharedPreferences
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Register SharedPreferencesHelper
  sl.registerLazySingleton<SharedPreferencesHelper>(
        () => SharedPreferencesHelper(sharedPreferences),
  );
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://core2.day-off.app/Dayoff-v2/api/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = sl<SharedPreferencesHelper>().getToken() ?? '';
          if (token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options); // continue
        },
      ),
    );
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        logPrint: (obj) => debugPrint(obj.toString()), // Use print or debugPrint
      ),
    );


    return dio;
  });


  // Register API Service (DioService) and inject the Dio instance
  sl.registerLazySingleton<DioService>(() => DioService(sl<Dio>()));
  sl.registerLazySingleton<ApiService>(() => ApiService(sl<Dio>()));

  // Register Repository
  sl.registerLazySingleton<LeaveRequestRepository>(
        () => LeaveRequestRepositoryImpl(sl<ApiService>(), sl<AppDatabase>().leaveRequestDao),
  );

  // Register Converter
  sl.registerLazySingleton<EmployeeRequestConverter>(
        () => EmployeeRequestConverter(),
  );

  // Register UseCase (Use the interface `LeaveRequestRepository`, not the implementation)
  sl.registerLazySingleton<LeaveRequestUseCase>(
        () => LeaveRequestUseCaseImpl(sl<LeaveRequestRepository>(), sl<EmployeeRequestConverter>()),
  );
  sl.registerLazySingleton<LoginRepository>(
        () => LoginRepositoryImpl(sl<DioService>()),
  );
  sl.registerLazySingleton<LoginUseCase>(
        () => LoginUseCaseImpl(sl<LoginRepository>()),
  );

  // Register BLoC
  sl.registerFactory(
        () => CalendarScreenBloc(leaveRequestUseCase: sl<LeaveRequestUseCase>()),
  );
  sl.registerLazySingleton(() => SettingScreenBloc(sl<SharedPreferencesHelper>()));


  sl.registerFactory(
        () => LoginBloc(sl<LoginUseCase>(), sl<SharedPreferencesHelper>()),
  );

  sl.registerFactory(
        () => BalancePageBloc(),
  );
  sl.registerFactory(
        () => ManageStorageBloc(),
  );
}
