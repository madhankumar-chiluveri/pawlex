import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pawlex/core/constants/app_init.dart';
import 'package:pawlex/core/theme/pawlex_theme.dart';
import 'package:pawlex/features/auth/bloc/auth_bloc.dart';
import 'package:pawlex/features/auth/bloc/auth_state.dart';
import 'package:pawlex/features/auth/models/user_model.dart';
import 'package:pawlex/features/parent/bloc/parent_bloc.dart';
import 'package:pawlex/features/caretaker/bloc/caretaker_bloc.dart';
import 'package:pawlex/features/admin/bloc/admin_bloc.dart';
import 'package:pawlex/core/widgets/pawlex_widgets.dart';
import 'package:pawlex/features/parent/screens/parent_home.dart';
import 'package:pawlex/main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    if (getIt.isRegistered<SharedPreferences>()) {
      await getIt.reset();
    }
    await AppInit.init();
  });

  testWidgets('MainRoleShell renders parent home without exception',
      (WidgetTester tester) async {
    final user = UserProfile(
      name: 'Test Parent',
      email: 'test@example.com',
      phone: '1234567890',
      role: PawlexRole.parent,
    );

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(create: (_) => AuthBloc()),
          BlocProvider<ParentBloc>(create: (_) => ParentBloc()),
          BlocProvider<CaretakerBloc>(create: (_) => CaretakerBloc()),
          BlocProvider<AdminBloc>(create: (_) => AdminBloc()),
        ],
        child: MaterialApp(
          theme: PawlexTheme.lightTheme,
          home: MainRoleShell(
            authState: AuthAuthenticated(
              user: user,
              activeRole: PawlexRole.parent,
            ),
          ),
        ),
      ),
    );

    await tester.pump();
    
    final mainRoleShellFinder = find.byType(MainRoleShell);
    final parentHomeFinder = find.byType(ParentHome);
    final bottomNavBarFinder = find.byType(BottomNavBar);
    
    expect(mainRoleShellFinder, findsOneWidget);
    expect(parentHomeFinder, findsOneWidget);
    expect(bottomNavBarFinder, findsOneWidget);

    final mainRoleShellRect = tester.getRect(mainRoleShellFinder);
    final parentHomeRect = tester.getRect(parentHomeFinder);
    final bottomNavBarRect = tester.getRect(bottomNavBarFinder);

    // Verify MainRoleShell takes up the entire 800x600 test screen
    expect(mainRoleShellRect.width, equals(800.0));
    expect(mainRoleShellRect.height, equals(600.0));

    // Verify ParentHome occupies vertical space but is not collapsed
    expect(parentHomeRect.height, greaterThan(0.0));

    // Verify BottomNavBar is at the bottom of the screen
    expect(bottomNavBarRect.bottom, equals(600.0));
    expect(bottomNavBarRect.height, lessThan(150.0));

    // Pump to drain any pending mock API timers
    await tester.pump(const Duration(seconds: 3));

    final ex = tester.takeException();
    expect(ex, isNull);
  });
}
