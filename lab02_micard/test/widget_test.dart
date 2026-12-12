import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab02_micard/main.dart';
void main() { testWidgets('Lab 2 smoke test', (tester) async {
 await tester.pumpWidget(const MaterialApp(home: ProfilePage())); expect(find.text('MiCard'), findsOneWidget); expect(find.text('Phone'), findsOneWidget);
 }); }
