import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:practices/main.dart';

void main() {
  const MethodChannel biometricChannel =
      MethodChannel('com.example.app/biometric');

  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(biometricChannel, null);
  });

  testWidgets('iOS routing & biometric MethodChannel verification',
      (WidgetTester tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

    final List<String> invokedMethods = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(biometricChannel, (MethodCall call) async {
      invokedMethods.add(call.method);
      if (call.method == 'checkBiometric') return 'available';
      if (call.method == 'authenticate') return 'success';
      return null;
    });

    await tester.pumpWidget(const MyApp());

    // 1. Verify iOS routing label appears (not Android/Kotlin)
    expect(find.text('iOS Native (Swift · AppDelegate.swift)'), findsOneWidget);
    expect(
      find.text('Android Native (Kotlin · MainActivity.kt)'),
      findsNothing,
    );

    // 2. Tap "Check Biometric" and verify MethodChannel call
    await tester.tap(find.text('Check Biometric'));
    await tester.pumpAndSettle();
    expect(invokedMethods, contains('checkBiometric'));
    expect(find.text('available'), findsOneWidget);

    // 3. Tap "Authenticate" and verify MethodChannel call
    await tester.tap(find.text('Authenticate'));
    await tester.pumpAndSettle();
    expect(invokedMethods, contains('authenticate'));
    expect(find.text('Authentication Successful'), findsOneWidget);
  });
}
