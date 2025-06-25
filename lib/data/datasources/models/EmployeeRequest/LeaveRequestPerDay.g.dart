// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'LeaveRequestPerDay.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestPerDay _$LeaveRequestPerDayFromJson(Map<String, dynamic> json) =>
    LeaveRequestPerDay(
      acceptedRequests: (json['AcceptedRequests'] as List<dynamic>)
          .map((e) => AcceptedRequests.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LeaveRequestPerDayToJson(LeaveRequestPerDay instance) =>
    <String, dynamic>{
      'AcceptedRequests': instance.acceptedRequests,
    };
