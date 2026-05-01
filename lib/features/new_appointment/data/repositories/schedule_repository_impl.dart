import 'dart:convert';
import 'package:flutter/services.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../models/schedule_data.dart';

class ScheduleRepositoryImpl implements ScheduleRepository {
  @override
  Future<ScheduleData> loadScheduleData() async {
    final json = await rootBundle.loadString('assets/data/schedule.json');
    return ScheduleData.fromJson(jsonDecode(json));
  }
}
