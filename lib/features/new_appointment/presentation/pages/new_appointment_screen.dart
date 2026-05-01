import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/new_appointment_cubit.dart';
import '../widgets/date_section_widget.dart';
import '../widgets/service_section_widget.dart';
import '../widgets/slots_section_widget.dart';
import '../widgets/confirm_button_widget.dart';

class NewAppointmentScreen extends StatelessWidget {
  const NewAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewAppointmentCubit, NewAppointmentState>(
      listener: (context, state) {
        if (state is NewAppointmentBooked) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.bookingJson),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 4),
            ),
          );
          context.read<NewAppointmentCubit>().resetAfterBooking();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Новий запис'), centerTitle: true),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, NewAppointmentState state) {
    if (state is NewAppointmentLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is NewAppointmentError) {
      return Center(child: Text('Помилка: ${state.message}'));
    }

    if (state is NewAppointmentLoaded) {
      return Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ServiceSectionWidget(
                    services: state.services,
                    selectedService: state.selectedService,
                  ),
                  const SizedBox(height: 24),
                  DateSectionWidget(selectedDate: state.selectedDate),
                  const SizedBox(height: 24),
                  SlotsSectionWidget(
                    slots: state.slots,
                    selectedSlot: state.selectedSlot,
                  ),
                ],
              ),
            ),
          ),
          ConfirmButtonWidget(selectedSlot: state.selectedSlot),
        ],
      );
    }

    return const SizedBox.shrink();
  }
}
