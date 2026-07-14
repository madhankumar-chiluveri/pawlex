abstract class CaretakerEvent {}

class LoadCaretakerSchedule extends CaretakerEvent {}

class CaretakerToggleTask extends CaretakerEvent {
  final int index;
  CaretakerToggleTask(this.index);
}

class CaretakerClaimJob extends CaretakerEvent {
  final String petName;
  final String taskType;
  CaretakerClaimJob(this.petName, this.taskType);
}

