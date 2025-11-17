import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_frontend/main.dart';

void main() {
  testWidgets('Shows loading indicator initially', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Shows either Login or Events screen title after resolving auth state',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    // Let the FutureBuilder resolve
    await tester.pumpAndSettle();
    // We expect either a Login app bar or Events app bar depending on token presence
    final loginTitle = find.text('Login');
    final eventsTitle = find.text('Events');
    expect(loginTitle.evaluate().isNotEmpty || eventsTitle.evaluate().isNotEmpty, true);
  });
}
