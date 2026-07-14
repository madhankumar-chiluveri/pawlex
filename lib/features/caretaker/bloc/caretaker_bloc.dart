import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_init.dart';
import '../services/caretaker_service.dart';
import '../models/caretaker_models.dart';
import 'caretaker_event.dart';
import 'caretaker_state.dart';

class CaretakerBloc extends Bloc<CaretakerEvent, CaretakerState> {
  final CaretakerService _caretakerService;

  CaretakerBloc({CaretakerService? caretakerService})
      : _caretakerService = caretakerService ?? getIt<CaretakerService>(),
        super(CaretakerLoading()) {
    on<LoadCaretakerSchedule>((event, emit) async {
      emit(CaretakerLoading());
      try {
        final jobs = await _caretakerService.fetchSchedule();
        final tasks = await _caretakerService.fetchChecklist();
        emit(CaretakerLoaded(jobs: jobs, tasks: tasks));
      } catch (e) {
        emit(CaretakerError(e.toString().replaceAll('Exception: ', '')));
      }
    });

    on<CaretakerToggleTask>((event, emit) {
      if (state is CaretakerLoaded) {
        final curr = state as CaretakerLoaded;
        final updatedTasks = List<ChecklistTask>.from(curr.tasks);
        final item = updatedTasks[event.index];
        updatedTasks[event.index] = item.copyWith(isDone: !item.isDone);
        emit(CaretakerLoaded(jobs: curr.jobs, tasks: updatedTasks));
      }
    });

    on<CaretakerClaimJob>((event, emit) async {
      try {
        await _caretakerService.claimJob(event.petName, event.taskType);
        // Refresh the schedule
        final jobs = await _caretakerService.fetchSchedule();
        final tasks = await _caretakerService.fetchChecklist();
        emit(CaretakerLoaded(jobs: jobs, tasks: tasks));
      } catch (e) {
        emit(CaretakerError(e.toString().replaceAll('Exception: ', '')));
      }
    });
  }
}

