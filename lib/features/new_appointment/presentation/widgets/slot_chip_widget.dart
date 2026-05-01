import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/services/slot_generator_service.dart';
import '../cubit/new_appointment_cubit.dart';

class SlotChipWidget extends StatelessWidget {
  final SlotResult slot;
  final bool isSelected;

  const SlotChipWidget({
    super.key,
    required this.slot,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Tooltip(
      message: slot.reason ?? '',
      child: GestureDetector(
        onTap: () {
          if (slot.isAvailable) {
            context.read<NewAppointmentCubit>().selectSlot(slot);
            return;
          }

          if (slot.reason == null || slot.reason!.isEmpty) return;

          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text('${slot.startTime}: ${slot.reason}'),
                duration: const Duration(seconds: 2),
              ),
            );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _backgroundColor(colorScheme),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? colorScheme.primary : Colors.transparent,
              width: 2,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            slot.startTime,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: _textColor(),
            ),
          ),
        ),
      ),
    );
  }

  Color _backgroundColor(ColorScheme colorScheme) {
    if (!slot.isAvailable) return Colors.grey[200]!;
    if (isSelected) return colorScheme.primary;
    return colorScheme.primaryContainer;
  }

  Color _textColor() {
    if (!slot.isAvailable) return Colors.grey;
    if (isSelected) return Colors.white;
    return Colors.black87;
  }
}
