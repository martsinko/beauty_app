import 'package:json_annotation/json_annotation.dart';

part 'service.g.dart';

@JsonSerializable()
class Service {
  final String id;
  final String name;
  final int durationMinutes;

  const Service({
    required this.id,
    required this.name,
    required this.durationMinutes,
  });

  Duration get duration => Duration(minutes: durationMinutes);

  factory Service.fromJson(Map<String, dynamic> json) =>
      _$ServiceFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceToJson(this);
}
