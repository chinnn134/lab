import 'dart:math';
import 'package:flutter/material.dart';
import 'lab_ui.dart';
void main() => runLab('Magic 8 Ball', const BallPage(), seed: const Color(0xff6951ce), dark: true);
class BallPage extends StatefulWidget {
  const BallPage({super.key});
  @override State<BallPage> createState() => _BallPageState();
}
class _BallPageState extends State<BallPage> {
  final random = Random(); final question = TextEditingController();
  final answers = ['Yes', 'No', 'Ask again later', 'Definitely', 'Not now'];
  String answer = '8'; String lastQuestion = '';
  void ask() => setState(() {answer = answers[random.nextInt(answers.length)]; lastQuestion = question.text.trim();});
  @override void dispose() {question.dispose(); super.dispose();}
  @override Widget build(BuildContext context) => LabScreen(title: 'Magic 8 Ball', subtitle: 'LAB 04  •  ASK A YES / NO QUESTION', child: Column(children: [
    TextField(controller: question, onSubmitted: (_) => ask(), decoration: const InputDecoration(border: OutlineInputBorder(), labelText: 'Your question (optional)')),
    const SizedBox(height: 28), GestureDetector(onTap: ask, child: Container(width: 250, height: 250, decoration: const BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [Color(0xff454b62), Color(0xff090b13)], center: Alignment(-.4,-.4))), child: Center(child: Container(width: 145, height: 145, alignment: Alignment.center, padding: const EdgeInsets.all(16), decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xff2f3a8e)), child: Text(answer, textAlign: TextAlign.center, style: const TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold)))))),
    const SizedBox(height: 24), if(lastQuestion.isNotEmpty) Text(lastQuestion, textAlign: TextAlign.center),
    const SizedBox(height: 12), FilledButton(onPressed: ask, child: const Text('Ask the ball')),
    const SizedBox(height: 12), const Text('For entertainment only.'),
  ]));
}
