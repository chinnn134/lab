import 'package:flutter/material.dart';
import 'lab_ui.dart';
void main() => runLab('I Am Rich', const RichPage(), seed: const Color(0xff13b8ae), dark: true);
class RichPage extends StatelessWidget {
  const RichPage({super.key});
  @override
  Widget build(BuildContext context) => LabScreen(title: 'I Am Rich', subtitle: 'LAB 01  •  FIRST FLUTTER APP', child: Column(children: [
    const SizedBox(height: 24),
    Image.asset('assets/diamond.png', width: 260, height: 260, semanticLabel: 'Diamond'),
    const SizedBox(height: 24),
    Text('I AM RICH', style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 5)),
    const SizedBox(height: 12), const Text('My first Flutter application', textAlign: TextAlign.center),
    const SizedBox(height: 30), const Chip(label: Text('StatelessWidget · Image · Scaffold')),
  ]));
}
