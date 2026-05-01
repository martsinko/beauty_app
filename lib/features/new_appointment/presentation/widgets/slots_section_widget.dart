import 'package:beauty_app/core/constants/app_string.dart';
import 'package:flutter/material.dart';

import '../../domain/services/slot_generator_service.dart';
import 'slot_chip_widget.dart';

class SlotsSectionWidget extends StatelessWidget {
  final List<SlotResult> slots;
  final SlotResult? selectedSlot;

  const SlotsSectionWidget({super.key, required this.slots, this.selectedSlot});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppString.freeTime,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        if (slots.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Text(
                AppString.zeroSlots,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 2.2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: slots.length,
            itemBuilder: (ctx, i) {
              final slot = slots[i];
              final isSelected = selectedSlot?.startTime == slot.startTime;

              return SlotChipWidget(slot: slot, isSelected: isSelected);
            },
          ),
      ],
    );
  }
}
