import '../../data/models/schedule_data.dart';

abstract class ScheduleRepository {
  Future<ScheduleData> loadScheduleData();
}
