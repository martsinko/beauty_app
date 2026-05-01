import 'package:beauty_app/core/constants/app_string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/new_appointment_cubit.dart';
import 'date_card_widget.dart';

class DateSectionWidget extends StatelessWidget {
  final DateTime selectedDate;

  const DateSectionWidget({super.key, required this.selectedDate});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppString.date,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 72,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 7,
            itemBuilder: (ctx, i) {
              final date = DateTime.now().add(Duration(days: i));
              final isSelected = _isSameDay(date, selectedDate);

              return GestureDetector(
                onTap: () {
                  context.read<NewAppointmentCubit>().selectDate(date);
                },
                child: DateCardWidget(date: date, isSelected: isSelected),
              );
            },
          ),
        ),
      ],
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
