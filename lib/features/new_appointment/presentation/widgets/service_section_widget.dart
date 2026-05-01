import 'package:beauty_app/core/constants/app_string.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/service.dart';
import '../cubit/new_appointment_cubit.dart';

class ServiceSectionWidget extends StatelessWidget {
  final List<Service> services;
  final Service selectedService;

  const ServiceSectionWidget({
    super.key,
    required this.services,
    required this.selectedService,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppString.service,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<Service>(
          initialValue: selectedService,
          isExpanded: true,
          decoration: InputDecoration(
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          items: services
              .map(
                (s) => DropdownMenuItem(
                  value: s,
                  child: Text(
                    '${s.name}  •  ${s.durationMinutes} хв',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: (s) {
            if (s != null) {
              context.read<NewAppointmentCubit>().selectService(s);
            }
          },
        ),
      ],
    );
  }
}
