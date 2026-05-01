import '../../../../core/utils/time_helpers.dart';
import 'slot_status.dart';

class Slot {
  final DateTime start;
  final DateTime end;
  final SlotStatus status;

  const Slot({required this.start, required this.end, required this.status});

  bool get isAvailable => status == SlotStatus.available;
  bool get isDisabled => status.isDisabled;
  String get reason => status.reason;
  String get startLabel => formatTime(start);
  String get endLabel => formatTime(end);

  Map<String, dynamic> toConfirmJson(String serviceId) => {
    'serviceId': serviceId,
    'date': formatDate(start),
    'startTime': startLabel,
    'endTime': endLabel,
  };

  @override
  bool operator ==(Object other) =>
      other is Slot && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);
}
