import '../models/caretaker_models.dart';

abstract class CaretakerState {}

class CaretakerLoading extends CaretakerState {}

class CaretakerError extends CaretakerState {
  final String message;
  CaretakerError(this.message);
}

class CaretakerLoaded extends CaretakerState {
  final List<CaretakerJob> jobs;
  final List<ChecklistTask> tasks;

  CaretakerLoaded({required this.jobs, required this.tasks});
}
