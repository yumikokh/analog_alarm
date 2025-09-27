import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:analog_alarm/main.dart';

void main() {
  testWidgets('Alarm screen loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AnalogAlarmApp(),
      ),
    );

    expect(find.text('アラーム'), findsOneWidget);
    expect(find.text('編集'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}