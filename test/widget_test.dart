import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pool_ai/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Mock SharedPreferences
    SharedPreferences.setMockInitialValues({});

    // Build our app and trigger a frame.
    await tester.pumpWidget(const PoolAIApp());

    // Verify that Splash Screen appears
    expect(find.text('Pool AI'), findsOneWidget);

    // Pump to trigger the navigation timer (3 seconds) + HomeScreen animation delays (approx 1.5s)
    // We use pump(duration) because we have infinite animations
    await tester.pump(const Duration(seconds: 5));

    // We need another pump to process the navigation frame and ensure widgets are built
    await tester.pump();

    // Verify that Splash Screen is gone and Home Screen appears
    // Home Screen has "Design Your Dream Pool"
    expect(find.text('Design Your\nDream Pool'), findsOneWidget);

    // Dispose the app to stop infinite animations
    await tester.pumpWidget(const SizedBox());

    // Pump again to ensure disposal is processed and verify no timers
    await tester.pump(const Duration(seconds: 1));
  });
}
