// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task2/main.dart';

void main() {
  testWidgets('World Clock app renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Check App title
    expect(find.text('World Clock'), findsOneWidget);

    // Verify Current Location card exists
    expect(find.text('Current Location'), findsOneWidget);

    // Verify World Cities list is rendered
    expect(find.text('World Cities'), findsOneWidget);
    expect(find.text('Kathmandu'), findsOneWidget);
    expect(find.text('London'), findsOneWidget);
    expect(find.text('New York'), findsOneWidget);
    expect(find.text('Tokyo'), findsOneWidget);

    // Verify bottom navigation exists
    expect(find.byIcon(Icons.access_time), findsOneWidget);
    expect(find.byIcon(Icons.alarm), findsOneWidget);
    expect(find.byIcon(Icons.timer), findsOneWidget);
  });
}
