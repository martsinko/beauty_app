// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'working_hours.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkingHours _$WorkingHoursFromJson(Map<String, dynamic> json) => WorkingHours(
  start: json['start'] as String,
  end: json['end'] as String,
  breaks: (json['breaks'] as List<dynamic>)
      .map((e) => BreakInterval.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$WorkingHoursToJson(WorkingHours instance) =>
    <String, dynamic>{
      'start': instance.start,
      'end': instance.end,
      'breaks': instance.breaks,
    };
