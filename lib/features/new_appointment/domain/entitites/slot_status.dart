enum SlotStatus { available, booked, onBreak, past, tooShort }

extension SlotStatusX on SlotStatus {
  bool get isDisabled => this != SlotStatus.available;

  String get reason => switch (this) {
    SlotStatus.available => '',
    SlotStatus.booked => 'Зайнято або потрібен буфер',
    SlotStatus.onBreak => 'Перерва майстра',
    SlotStatus.past => 'Час вже минув',
    SlotStatus.tooShort => 'Не вистачає часу до закриття',
  };
}
