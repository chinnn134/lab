import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab03_dicee/main.dart';
void main() { testWidgets('Lab 3 smoke test', (tester) async {
 await tester.pumpWidget(const MaterialApp(home: DicePage())); expect(find.text('Total: 2'), findsOneWidget); await tester.tap(find.text('Roll dice')); await tester.pump(); expect(find.text('Rolls: 1'), findsOneWidget); await tester.tap(find.text('Reset')); await tester.pump(); expect(find.text('Rolls: 0'), findsOneWidget);
 }); }
