import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab04_magic_8_ball/main.dart';
void main() { testWidgets('Lab 4 smoke test', (tester) async {
 await tester.pumpWidget(const MaterialApp(home: BallPage())); expect(find.text('8'), findsOneWidget); await tester.tap(find.text('Ask the ball')); await tester.pump(); expect(find.text('8'), findsNothing);
 }); }
