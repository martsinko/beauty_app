import '../../data/models/appointment.dart';
import '../../data/models/break_interval.dart';
import '../../data/models/schedule_data.dart';
import '../../data/models/service.dart';

class SlotResult {
  final String startTime;
  final String endTime;
  final bool isAvailable;
  final String? reason;
  const SlotResult({
    required this.startTime,
    required this.endTime,
    required this.isAvailable,
    this.reason,
  });
}

class SlotGeneratorService {
  static const int _stepMinutes = 15;

  List<SlotResult> generateSlots({
    required ScheduleData data,
    required Service service,
    required DateTime date,
  }) {
    final workStart = _toMinutes(data.workingHours.start);
    final workEnd = _toMinutes(data.workingHours.end);
    final duration = service.durationMinutes;
    final buffer = data.bufferMinutes;

    final String dateKey = _formatDate(date);
    final dayAppointments = data.appointments
        .where((a) => a.date == dateKey)
        .toList();

    final List<SlotResult> results = [];

    for (int start = workStart; start < workEnd; start += _stepMinutes) {
      final int end = start + duration;

      if (end > workEnd) break;

      if (_isToday(date)) {
        final nowMinutes = DateTime.now().hour * 60 + DateTime.now().minute;
        if (start < nowMinutes) {
          results.add(
            SlotResult(
              startTime: _fromMinutes(start),
              endTime: _fromMinutes(end),
              isAvailable: false,
              reason: 'Час вже минув',
            ),
          );
          continue;
        }
      }

      final breakOverlap = _findBreakOverlap(
        data.workingHours.breaks,
        start,
        end,
      );
      if (breakOverlap != null) {
        results.add(
          SlotResult(
            startTime: _fromMinutes(start),
            endTime: _fromMinutes(end),
            isAvailable: false,
            reason: breakOverlap.label,
          ),
        );
        continue;
      }

      final appointmentOverlap = _findAppointmentOverlap(
        dayAppointments,
        start,
        end,
        buffer,
      );
      if (appointmentOverlap != null) {
        results.add(
          SlotResult(
            startTime: _fromMinutes(start),
            endTime: _fromMinutes(end),
            isAvailable: false,
            reason: 'Зайнято (${appointmentOverlap.clientName})',
          ),
        );
        continue;
      }

      results.add(
        SlotResult(
          startTime: _fromMinutes(start),
          endTime: _fromMinutes(end),
          isAvailable: true,
        ),
      );
    }

    return results;
  }

  BreakInterval? _findBreakOverlap(
    List<BreakInterval> breaks,
    int start,
    int end,
  ) {
    for (final b in breaks) {
      final bStart = _toMinutes(b.start);
      final bEnd = _toMinutes(b.end);
      if (_overlaps(start, end, bStart, bEnd)) {
        return b;
      }
    }
    return null;
  }

  Appointment? _findAppointmentOverlap(
    List<Appointment> appointments,
    int start,
    int end,
    int buffer,
  ) {
    for (final a in appointments) {
      final aStart = _toMinutes(a.start);
      final aEnd = _toMinutes(a.end);
      if (_overlaps(start - buffer, end + buffer, aStart, aEnd)) {
        return a;
      }
    }
    return null;
  }

  bool _overlaps(int aStart, int aEnd, int bStart, int bEnd) {
    return aStart < bEnd && aEnd > bStart;
  }

  int _toMinutes(String time) {
    final parts = time.split(':');
    return int.parse(parts[0]) * 60 + int.parse(parts[1]);
  }

  String _fromMinutes(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
  }

  String _formatDate(DateTime date) {
    return '${date.year}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
