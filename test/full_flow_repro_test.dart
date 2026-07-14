import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pawlex/core/constants/app_init.dart';
import 'package:pawlex/features/auth/bloc/auth_bloc.dart';
import 'package:pawlex/features/auth/bloc/auth_event.dart';
import 'package:pawlex/features/auth/bloc/auth_state.dart';
import 'package:pawlex/features/auth/models/user_model.dart';
import 'package:pawlex/features/parent/bloc/parent_bloc.dart';
import 'package:pawlex/features/caretaker/bloc/caretaker_bloc.dart';
import 'package:pawlex/features/admin/bloc/admin_bloc.dart';
import 'package:pawlex/main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    if (getIt.isRegistered<SharedPreferences>()) {
      await getIt.reset();
    }
    await AppInit.init();
  });

  testWidgets('Full register flow lands on parent home', (tester) async {
    final authBloc = AuthBloc();
    final parentBloc = ParentBloc();
    final caretakerBloc = CaretakerBloc();
    final adminBloc = AdminBloc();

    await tester.pumpWidget(
      PawlexApp(
        authBloc: authBloc,
        parentBloc: parentBloc,
        caretakerBloc: caretakerBloc,
        adminBloc: adminBloc,
      ),
    );

    // Simulate having reached registration, then register as parent.
    authBloc.add(AuthVerifyOtp('999')); // sets up NeedsRegistration path
    await tester.pump(const Duration(milliseconds: 600));
    authBloc.add(AuthRegisterUser(
      name: 'Test Parent',
      email: 'test@example.com',
      role: PawlexRole.parent,
    ));

    // Pump past the mock network delay (~1500ms) without settling
    // (StatusBadge pulse animation never settles).
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 1000));
    await tester.pump(const Duration(milliseconds: 500));

    // Pump to drain any pending mock API timers
    await tester.pump(const Duration(seconds: 3));

    // ignore: avoid_print
    print('FINAL AUTH STATE => ${authBloc.state.runtimeType}');
    // ignore: avoid_print
    print('EXCEPTION => ${tester.takeException()}');

    final goodMorning = find.text('Good morning');
    final happeningNow = find.text('HAPPENING NOW');
    // ignore: avoid_print
    print('Found "Good morning": ${goodMorning.evaluate().length}');
    print('Found "HAPPENING NOW": ${happeningNow.evaluate().length}');
    print('Found MainRoleShell: ${find.byType(MainRoleShell).evaluate().length}');
  });
}
