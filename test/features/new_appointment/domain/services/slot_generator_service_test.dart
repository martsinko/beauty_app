import 'package:beauty_app/features/new_appointment/data/models/appointment.dart';
import 'package:beauty_app/features/new_appointment/data/models/break_interval.dart';
import 'package:beauty_app/features/new_appointment/data/models/schedule_data.dart';
import 'package:beauty_app/features/new_appointment/data/models/service.dart';
import 'package:beauty_app/features/new_appointment/data/models/working_hours.dart';
import 'package:beauty_app/features/new_appointment/domain/services/slot_generator_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SlotGeneratorService slotGenerator;

  const manicure = Service(id: 's1', name: 'Манікюр', durationMinutes: 60);
  const pedicure = Service(id: 's2', name: 'Педикюр', durationMinutes: 90);
  const complexService = Service(
    id: 's4',
    name: 'Комплекс манікюр+педикюр',
    durationMinutes: 150,
  );

  setUp(() {
    slotGenerator = SlotGeneratorService();
  });

  group('SlotGeneratorService.generateSlots', () {
    test(
      'builds 15-minute start times and excludes slots past closing time',
      () {
        final slots = slotGenerator.generateSlots(
          data: _buildSchedule(),
          service: pedicure,
          date: DateTime(2026, 5, 5),
        );

        expect(slots.first.startTime, '10:00');
        expect(slots.first.endTime, '11:30');
        expect(slots.last.startTime, '18:30');
        expect(slots.last.endTime, '20:00');
        expect(slots.where((slot) => slot.startTime == '18:45'), isEmpty);
      },
    );

    test('marks slots that intersect the lunch break as unavailable', () {
      final slots = slotGenerator.generateSlots(
        data: _buildSchedule(),
        service: manicure,
        date: DateTime(2026, 5, 5),
      );

      final beforeLunch = _slotByStart(slots, '13:30');
      final lunchStart = _slotByStart(slots, '14:00');
      final afterLunch = _slotByStart(slots, '15:00');

      expect(beforeLunch.isAvailable, isFalse);
      expect(beforeLunch.reason, 'Обід');
      expect(lunchStart.isAvailable, isFalse);
      expect(lunchStart.reason, 'Обід');
      expect(afterLunch.isAvailable, isTrue);
      expect(afterLunch.reason, isNull);
    });

    test(
      'applies a 15-minute buffer before and after existing appointments',
      () {
        final slots = slotGenerator.generateSlots(
          data: _buildSchedule(
            appointments: const [
              Appointment(
                id: 'a1',
                date: '2026-04-28',
                start: '11:00',
                end: '12:00',
                clientName: 'Олена',
              ),
            ],
          ),
          service: manicure,
          date: DateTime(2026, 4, 28),
        );

        final beforeBuffer = _slotByStart(slots, '10:00');
        final overlapsBeforeAppointment = _slotByStart(slots, '10:15');
        final overlapsAfterAppointment = _slotByStart(slots, '12:00');
        final afterBuffer = _slotByStart(slots, '12:15');
        final laterAvailableSlot = _slotByStart(slots, '12:30');

        expect(beforeBuffer.isAvailable, isFalse);
        expect(beforeBuffer.reason, 'Зайнято (Олена)');
        expect(overlapsBeforeAppointment.isAvailable, isFalse);
        expect(overlapsBeforeAppointment.reason, 'Зайнято (Олена)');
        expect(overlapsAfterAppointment.isAvailable, isFalse);
        expect(overlapsAfterAppointment.reason, 'Зайнято (Олена)');
        expect(afterBuffer.isAvailable, isTrue);
        expect(laterAvailableSlot.isAvailable, isTrue);
      },
    );

    test(
      'returns no available slots when every free window is shorter than the service',
      () {
        final slots = slotGenerator.generateSlots(
          data: _buildSchedule(
            workingHours: const WorkingHours(
              start: '10:00',
              end: '20:00',
              breaks: [],
            ),
            appointments: const [
              Appointment(
                id: 'a1',
                date: '2026-05-06',
                start: '10:00',
                end: '13:00',
                clientName: 'Марія',
              ),
              Appointment(
                id: 'a2',
                date: '2026-05-06',
                start: '15:30',
                end: '20:00',
                clientName: 'Ірина',
              ),
            ],
          ),
          service: complexService,
          date: DateTime(2026, 5, 6),
        );

        expect(slots.where((slot) => slot.isAvailable), isEmpty);
      },
    );

    test('marks already-started slots as unavailable for today', () {
      final slots = slotGenerator.generateSlots(
        data: _buildSchedule(
          workingHours: const WorkingHours(
            start: '00:00',
            end: '23:59',
            breaks: [],
          ),
        ),
        service: const Service(
          id: 's5',
          name: 'Швидка послуга',
          durationMinutes: 15,
        ),
        date: DateTime.now(),
      );

      final now = DateTime.now();
      final nowMinutes = now.hour * 60 + now.minute;
      final pastSlots = slots
          .where((slot) => _toMinutes(slot.startTime) < nowMinutes)
          .toList();

      if (nowMinutes == 0) {
        expect(pastSlots, isEmpty);
        return;
      }

      expect(pastSlots, isNotEmpty);
      expect(pastSlots.every((slot) => slot.isAvailable == false), isTrue);
      expect(pastSlots.last.reason, 'Час вже минув');
    });
  });
}

ScheduleData _buildSchedule({
  WorkingHours workingHours = const WorkingHours(
    start: '10:00',
    end: '20:00',
    breaks: [BreakInterval(start: '14:00', end: '15:00', label: 'Обід')],
  ),
  int bufferMinutes = 15,
  List<Service> services = const [
    Service(id: 's1', name: 'Манікюр', durationMinutes: 60),
    Service(id: 's2', name: 'Педикюр', durationMinutes: 90),
    Service(id: 's3', name: 'Брови', durationMinutes: 30),
    Service(id: 's4', name: 'Комплекс манікюр+педикюр', durationMinutes: 150),
  ],
  List<Appointment> appointments = const [],
}) {
  return ScheduleData(
    workingHours: workingHours,
    bufferMinutes: bufferMinutes,
    services: services,
    appointments: appointments,
  );
}

SlotResult _slotByStart(List<SlotResult> slots, String startTime) {
  return slots.firstWhere((slot) => slot.startTime == startTime);
}

int _toMinutes(String value) {
  final parts = value.split(':');
  return int.parse(parts[0]) * 60 + int.parse(parts[1]);
}
