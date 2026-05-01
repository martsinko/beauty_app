// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'break_interval.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BreakInterval _$BreakIntervalFromJson(Map<String, dynamic> json) =>
    BreakInterval(
      start: json['start'] as String,
      end: json['end'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$BreakIntervalToJson(BreakInterval instance) =>
    <String, dynamic>{
      'start': instance.start,
      'end': instance.end,
      'label': instance.label,
    };
