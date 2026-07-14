import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_init.dart';
import '../services/auth_service.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService _authService;
  String? _pendingPhone;

  AuthBloc({AuthService? authService})
      : _authService = authService ?? getIt<AuthService>(),
        super(AuthInitial()) {
    on<AuthSendOtp>((event, emit) async {
      emit(AuthLoading());
      try {
        await _authService.sendOtp(event.phone);
        _pendingPhone = event.phone;
        emit(AuthCodeSent(event.phone));
      } catch (e) {
        emit(AuthUnauthenticated());
      }
    });

    on<AuthVerifyOtp>((event, emit) async {
      emit(AuthLoading());
      await Future.delayed(const Duration(milliseconds: 400));
      emit(AuthNeedsRegistration(_pendingPhone ?? ''));
    });

    on<AuthRegisterUser>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await _authService.registerUser(
          name: event.name,
          email: event.email,
          phone: _pendingPhone ?? '',
          role: event.role,
        );
        emit(AuthAuthenticated(user: user, activeRole: event.role));
      } catch (e) {
        emit(AuthUnauthenticated());
      }
    });

    on<AuthSwitchRole>((event, emit) {
      if (state is AuthAuthenticated) {
        final curr = state as AuthAuthenticated;
        emit(AuthAuthenticated(user: curr.user, activeRole: event.role));
      }
    });

    on<AuthLogout>((event, emit) async {
      emit(AuthLoading());
      await _authService.logout();
      _pendingPhone = null;
      emit(AuthUnauthenticated());
    });

    on<AuthCheckStatus>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await _authService.getStoredUser();
        if (user != null) {
          emit(AuthAuthenticated(user: user, activeRole: user.role));
        } else {
          emit(AuthUnauthenticated());
        }
      } catch (_) {
        emit(AuthUnauthenticated());
      }
    });
  }
}

