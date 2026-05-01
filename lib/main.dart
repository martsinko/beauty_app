import 'package:beauty_app/features/new_appointment/data/repositories/schedule_repository_impl.dart';
import 'package:beauty_app/features/new_appointment/presentation/pages/new_appointment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'features/new_appointment/domain/services/slot_generator_service.dart';
import 'features/new_appointment/presentation/cubit/new_appointment_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('uk', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: BlocProvider(
        create: (context) => NewAppointmentCubit(
          repository: ScheduleRepositoryImpl(),
          slotGenerator: SlotGeneratorService(),
        )..loadData(),
        child: const NewAppointmentScreen(),
      ),
    );
  }
}
