import 'package:json_annotation/json_annotation.dart';
import 'AcceptedRequests.dart';

part 'LeaveRequestPerDay.g.dart'; // This is required for generated code

@JsonSerializable()
class LeaveRequestPerDay {
  @JsonKey(name: 'AcceptedRequests')
  final List<AcceptedRequests> acceptedRequests;

  LeaveRequestPerDay({required this.acceptedRequests});

  factory LeaveRequestPerDay.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestPerDayFromJson(json);

  Map<String, dynamic> toJson() => _$LeaveRequestPerDayToJson(this);
}
