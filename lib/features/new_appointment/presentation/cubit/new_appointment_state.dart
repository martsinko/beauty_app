part of 'new_appointment_cubit.dart';

abstract class NewAppointmentState extends Equatable {
  const NewAppointmentState();

  @override
  List<Object?> get props => [];
}

class NewAppointmentInitial extends NewAppointmentState {
  const NewAppointmentInitial();
}

class NewAppointmentLoading extends NewAppointmentState {
  const NewAppointmentLoading();
}

class NewAppointmentLoaded extends NewAppointmentState {
  final List<Service> services;
  final Service selectedService;
  final DateTime selectedDate;
  final List<SlotResult> slots;
  final SlotResult? selectedSlot;

  const NewAppointmentLoaded({
    required this.services,
    required this.selectedService,
    required this.selectedDate,
    required this.slots,
    this.selectedSlot,
  });

  NewAppointmentLoaded copyWith({
    List<Service>? services,
    Service? selectedService,
    DateTime? selectedDate,
    List<SlotResult>? slots,
    SlotResult? selectedSlot,
    bool clearSlot = false,
  }) {
    return NewAppointmentLoaded(
      services: services ?? this.services,
      selectedService: selectedService ?? this.selectedService,
      selectedDate: selectedDate ?? this.selectedDate,
      slots: slots ?? this.slots,
      selectedSlot: clearSlot ? null : (selectedSlot ?? this.selectedSlot),
    );
  }

  @override
  List<Object?> get props => [
    services,
    selectedService,
    selectedDate,
    slots,
    selectedSlot,
  ];
}

class NewAppointmentBooked extends NewAppointmentState {
  final String bookingJson; // те що виводимо в SnackBar

  const NewAppointmentBooked({required this.bookingJson});

  @override
  List<Object?> get props => [bookingJson];
}

class NewAppointmentError extends NewAppointmentState {
  final String message;

  const NewAppointmentError({required this.message});

  @override
  List<Object?> get props => [message];
}
