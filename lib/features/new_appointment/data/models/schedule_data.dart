import 'dart:convert';

import '../../../../core/utils/time_helpers.dart';
import 'appointment.dart';
import 'service.dart';
import 'working_hours.dart';

class ScheduleData {
  final WorkingHours workingHours;
  final int bufferMinutes;
  final List<Service> services;
  final List<Appointment> appointments;

  const ScheduleData({
    required this.workingHours,
    required this.bufferMinutes,
    required this.services,
    required this.appointments,
  });

  Duration get buffer => Duration(minutes: bufferMinutes);

  List<Appointment> appointmentsOn(DateTime date) => appointments
      .where((a) => isSameDay(DateTime.parse(a.date), date))
      .toList();

  factory ScheduleData.fromJson(Map<String, dynamic> json) => ScheduleData(
    workingHours: WorkingHours.fromJson(
      json['workingHours'] as Map<String, dynamic>,
    ),
    bufferMinutes: json['bufferMinutes'] as int,
    services: (json['services'] as List)
        .map((e) => Service.fromJson(e as Map<String, dynamic>))
        .toList(),
    appointments: (json['appointments'] as List)
        .map((e) => Appointment.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  factory ScheduleData.fromJsonString(String source) =>
      ScheduleData.fromJson(jsonDecode(source) as Map<String, dynamic>);

  Map<String, dynamic> toJson() => {
    'workingHours': workingHours.toJson(),
    'bufferMinutes': bufferMinutes,
    'services': services.map((e) => e.toJson()).toList(),
    'appointments': appointments.map((e) => e.toJson()).toList(),
  };
}
