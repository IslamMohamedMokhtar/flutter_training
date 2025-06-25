// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'LeaveRequestPerDayResponse.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LeaveRequestPerDayResponse _$LeaveRequestPerDayResponseFromJson(
        Map<String, dynamic> json) =>
    LeaveRequestPerDayResponse(
      LeaveRequestPerDay.fromJson(json['Results'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LeaveRequestPerDayResponseToJson(
        LeaveRequestPerDayResponse instance) =>
    <String, dynamic>{
      'Results': instance.result,
    };
