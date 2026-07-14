import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_init.dart';
import '../services/admin_service.dart';

import 'admin_event.dart';
import 'admin_state.dart';

class AdminBloc extends Bloc<AdminEvent, AdminState> {
  final AdminService _adminService;

  AdminBloc({AdminService? adminService})
      : _adminService = adminService ?? getIt<AdminService>(),
        super(
          AdminState(
            selectedCaretakerIndex: 0,
            durationMinutes: 30,
            searchQuery: '',
          ),
        ) {
    on<AdminSelectCaretaker>((event, emit) {
      emit(state.copyWith(selectedCaretakerIndex: event.index));
    });

    on<AdminSetDuration>((event, emit) {
      emit(state.copyWith(durationMinutes: event.duration));
    });

    on<AdminSearchClients>((event, emit) {
      emit(state.copyWith(searchQuery: event.query));
    });

    on<AdminAddVisitEvent>((event, emit) async {
      try {
        await _adminService.addVisit(event.petName, event.taskType, event.price);
      } catch (e) {
        print('AdminAddVisit error: $e');
      }
    });

    on<AdminAssignCaretakerEvent>((event, emit) async {
      try {
        await _adminService.assignCaretaker(
          event.petName,
          event.caretakerName,
          event.duration,
          event.price,
        );
      } catch (e) {
        print('AdminAssignCaretaker error: $e');
      }
    });
  }
}

