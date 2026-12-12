import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab07_destini/main.dart';
void main() { testWidgets('Lab 7 smoke test', (tester) async {
 await tester.pumpWidget(const MaterialApp(home: StoryPage())); await tester.tap(find.text('Follow the light')); await tester.pump(); expect(find.text('A mountain cabin'), findsOneWidget);
 }); }
