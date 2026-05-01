import 'package:json_annotation/json_annotation.dart';

import '../../../../core/utils/time_helpers.dart';

part 'break_interval.g.dart';

@JsonSerializable()
class BreakInterval {
  final String start;
  final String end;
  final String label;

  const BreakInterval({
    required this.start,
    required this.end,
    required this.label,
  });

  DateTime startOn(DateTime date) => parseTime(start, date);
  DateTime endOn(DateTime date) => parseTime(end, date);

  factory BreakInterval.fromJson(Map<String, dynamic> json) =>
      _$BreakIntervalFromJson(json);

  Map<String, dynamic> toJson() => _$BreakIntervalToJson(this);
}
