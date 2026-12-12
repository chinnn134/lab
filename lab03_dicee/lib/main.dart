import 'dart:math';
import 'package:flutter/material.dart';
import 'lab_ui.dart';
void main() => runLab('Dicee', const DicePage(), seed: Colors.red);
class DicePage extends StatefulWidget {
  const DicePage({super.key});
  @override State<DicePage> createState() => _DicePageState();
}
class _DicePageState extends State<DicePage> {
  final random = Random(); int left = 1, right = 1, rolls = 0;
  void roll() => setState(() {left = random.nextInt(6)+1; right = random.nextInt(6)+1; rolls++;});
  Widget die(int value) => Expanded(child: InkWell(onTap: roll, borderRadius: BorderRadius.circular(20), child: Image.asset('assets/dice$value.png', semanticLabel: 'Dice $value')));
  @override Widget build(BuildContext context) => LabScreen(title: 'Dicee', subtitle: 'LAB 03  •  TAP EITHER DICE TO ROLL', child: Column(children: [
    Text('Total: ${left + right}', style: Theme.of(context).textTheme.headlineMedium), const SizedBox(height: 24),
    Row(children: [die(left), const SizedBox(width: 18), die(right)]), const SizedBox(height: 30),
    FilledButton.icon(onPressed: roll, icon: const Icon(Icons.casino), label: const Text('Roll dice')), const SizedBox(height: 12), Text('Rolls: $rolls'),
    TextButton(onPressed: () => setState(() {left=1; right=1; rolls=0;}), child: const Text('Reset')),
  ]));
}
