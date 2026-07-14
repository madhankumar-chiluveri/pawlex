import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_init.dart';
import '../services/parent_service.dart';
import 'parent_event.dart';
import 'parent_state.dart';

class ParentBloc extends Bloc<ParentEvent, ParentState> {
  final ParentService _parentService;

  ParentBloc({ParentService? parentService})
      : _parentService = parentService ?? getIt<ParentService>(),
        super(ParentLoading()) {
    on<LoadParentHistory>((event, emit) async {
      emit(ParentLoading());
      try {
        final visits = await _parentService.fetchHistory();
        final pets = await _parentService.fetchPets();
        emit(ParentLoaded(selectedFilter: 'All', allVisits: visits, pets: pets));
      } catch (e) {
        emit(ParentError(e.toString().replaceAll('Exception: ', '')));
      }
    });

    on<ParentFilterHistory>((event, emit) {
      if (state is ParentLoaded) {
        final curr = state as ParentLoaded;
        emit(ParentLoaded(
          selectedFilter: event.petName,
          allVisits: curr.allVisits,
          pets: curr.pets,
        ));
      }
    });

    on<AddParentPet>((event, emit) async {
      final curr = state;
      try {
        await _parentService.addPet(event.pet);
        final pets = await _parentService.fetchPets();
        if (curr is ParentLoaded) {
          emit(ParentLoaded(
            selectedFilter: curr.selectedFilter,
            allVisits: curr.allVisits,
            pets: pets,
          ));
        } else {
          add(LoadParentHistory());
        }
      } catch (e) {
        emit(ParentError(e.toString().replaceAll('Exception: ', '')));
      }
    });

    on<BookParentVisit>((event, emit) async {
      final curr = state;
      try {
        await _parentService.bookVisit(event.visit);
        final visits = await _parentService.fetchHistory();
        if (curr is ParentLoaded) {
          emit(ParentLoaded(
            selectedFilter: curr.selectedFilter,
            allVisits: visits,
            pets: curr.pets,
          ));
        } else {
          add(LoadParentHistory());
        }
      } catch (e) {
        emit(ParentError(e.toString().replaceAll('Exception: ', '')));
      }
    });
  }
}

