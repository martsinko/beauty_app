import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../data/models/schedule_data.dart';
import '../../data/models/service.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../../domain/services/slot_generator_service.dart';

part 'new_appointment_state.dart';

class NewAppointmentCubit extends Cubit<NewAppointmentState> {
  final ScheduleRepository _repository;
  final SlotGeneratorService _slotGenerator;

  ScheduleData? _scheduleData;

  NewAppointmentCubit({
    required ScheduleRepository repository,
    required SlotGeneratorService slotGenerator,
  }) : _repository = repository,
       _slotGenerator = slotGenerator,
       super(const NewAppointmentInitial());

  Future<void> loadData() async {
    emit(const NewAppointmentLoading());

    try {
      _scheduleData = await _repository.loadScheduleData();

      final firstService = _scheduleData!.services.first;
      final today = DateTime.now();

      final slots = _generateSlots(service: firstService, date: today);

      emit(
        NewAppointmentLoaded(
          services: _scheduleData!.services,
          selectedService: firstService,
          selectedDate: today,
          slots: slots,
        ),
      );
    } catch (e) {
      emit(NewAppointmentError(message: e.toString()));
    }
  }

  void selectService(Service service) {
    final current = _currentLoaded;
    if (current == null) return;

    final slots = _generateSlots(service: service, date: current.selectedDate);

    emit(
      current.copyWith(selectedService: service, slots: slots, clearSlot: true),
    );
  }

  void selectDate(DateTime date) {
    final current = _currentLoaded;
    if (current == null) return;

    final slots = _generateSlots(service: current.selectedService, date: date);

    emit(current.copyWith(selectedDate: date, slots: slots, clearSlot: true));
  }

  void selectSlot(SlotResult slot) {
    final current = _currentLoaded;
    if (current == null) return;
    if (!slot.isAvailable) return;

    emit(current.copyWith(selectedSlot: slot));
  }

  void confirmBooking() {
    final current = _currentLoaded;
    if (current == null) return;
    if (current.selectedSlot == null) return;

    final slot = current.selectedSlot!;

    final json = jsonEncode({
      'serviceId': current.selectedService.id,
      'date': _formatDate(current.selectedDate),
      'startTime': slot.startTime,
      'endTime': slot.endTime,
    });

    print('✅ Новий запис: $json');

    emit(NewAppointmentBooked(bookingJson: json));
  }

  void resetAfterBooking() {
    if (state is NewAppointmentBooked) {
      loadData();
    }
  }

  NewAppointmentLoaded? get _currentLoaded {
    final state = this.state;
    return state is NewAppointmentLoaded ? state : null;
  }

  List<SlotResult> _generateSlots({
    required Service service,
    required DateTime date,
  }) {
    if (_scheduleData == null) return [];

    return _slotGenerator.generateSlots(
      data: _scheduleData!,
      service: service,
      date: date,
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }
}
