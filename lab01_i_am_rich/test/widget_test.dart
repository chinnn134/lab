import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab01_i_am_rich/main.dart';
void main() { testWidgets('Lab 1 smoke test', (tester) async {
 await tester.pumpWidget(const MaterialApp(home: RichPage())); expect(find.text('I AM RICH'), findsOneWidget); expect(find.byType(Image), findsOneWidget);
 }); }
