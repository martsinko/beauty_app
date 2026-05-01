import 'package:json_annotation/json_annotation.dart';

import '../../../../core/utils/time_helpers.dart';
import 'break_interval.dart';

part 'working_hours.g.dart';

@JsonSerializable()
class WorkingHours {
  final String start;
  final String end;
  final List<BreakInterval> breaks;

  const WorkingHours({
    required this.start,
    required this.end,
    required this.breaks,
  });

  DateTime startOn(DateTime date) => parseTime(start, date);
  DateTime endOn(DateTime date) => parseTime(end, date);

  factory WorkingHours.fromJson(Map<String, dynamic> json) =>
      _$WorkingHoursFromJson(json);

  Map<String, dynamic> toJson() => _$WorkingHoursToJson(this);
}
