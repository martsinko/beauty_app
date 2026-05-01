import '../../../../core/utils/time_helpers.dart';

class Appointment {
  final String id;
  final String clientName;
  final String date;
  final String start;
  final String end;

  const Appointment({
    required this.id,
    required this.clientName,
    required this.date,
    required this.start,
    required this.end,
  });

  DateTime get startDateTime => parseTime(start, DateTime.parse(date));
  DateTime get endDateTime => parseTime(end, DateTime.parse(date));

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
    id: json['id'] as String,
    clientName: json['clientName'] as String,
    date: json['date'] as String,
    start: json['start'] as String,
    end: json['end'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'clientName': clientName,
    'date': date,
    'start': start,
    'end': end,
  };
}
