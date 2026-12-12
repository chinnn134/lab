import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab06_quizzler/main.dart';
void main() { testWidgets('Lab 6 smoke test', (tester) async {
 await tester.pumpWidget(const MaterialApp(home: QuizPage())); await tester.tap(find.text('True')); await tester.pump(); expect(find.text('Question 2 / 10'), findsOneWidget);
 }); }
