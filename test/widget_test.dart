import 'package:flutter_test/flutter_test.dart';
import 'package:pawlex/main.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:pawlex/core/constants/app_init.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    if (getIt.isRegistered<SharedPreferences>()) {
      await getIt.reset();
    }
    await AppInit.init();
  });

  testWidgets('Splash Screen displays brand name test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PawlexApp());

    // Verify that Splash screen shows the Pawlex logo title
    expect(find.text('Pawlex'), findsOneWidget);

    // Advance virtual clock to trigger splash screen timer (2.5s)
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
