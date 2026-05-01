import 'package:beauty_app/core/constants/app_string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/services/slot_generator_service.dart';
import '../cubit/new_appointment_cubit.dart';

class ConfirmButtonWidget extends StatelessWidget {
  final SlotResult? selectedSlot;

  const ConfirmButtonWidget({super.key, this.selectedSlot});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: selectedSlot != null
            ? () => context.read<NewAppointmentCubit>().confirmBooking()
            : null,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          selectedSlot != null
              ? '${AppString.confirm}  ${selectedSlot!.startTime} – ${selectedSlot!.endTime}'
              : AppString.chooseTime,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
