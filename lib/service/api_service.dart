// my_api_service.dart

import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayRequest.dart';
import 'package:training_flutter/data/datasources/models/EmployeeRequest/LeaveRequestPerDayResponse.dart';

part 'api_service.g.dart'; // 👈 This line is required!

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio) = _ApiService;

  @POST("Companies/GetCalendarEvents")
  Future<HttpResponse<LeaveRequestPerDayResponse>> getCalendarEvents(@Body() LeaveRequestPerDayRequest request);

}
