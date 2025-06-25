import 'package:json_annotation/json_annotation.dart';
import 'LeaveRequestPerDay.dart';
import 'package:training_flutter/data/datasources/models/BaseResponseModel.dart';
part 'LeaveRequestPerDayResponse.g.dart';

@JsonSerializable()
class LeaveRequestPerDayResponse
    extends BaseResponseModel<LeaveRequestPerDay> {
  LeaveRequestPerDayResponse(LeaveRequestPerDay result) : super(result);

  factory LeaveRequestPerDayResponse.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestPerDayResponseFromJson(json);

  @override
  Map<String, dynamic> toJson(Object Function(LeaveRequestPerDay value) toJsonT) =>
      _$LeaveRequestPerDayResponseToJson(this);
}
