import 'package:flutter/material.dart';
import 'lab_ui.dart';
import 'quiz_brain.dart';
void main() => runLab('Quizzler', const QuizPage(), seed: Colors.indigo, dark: true);
class QuizPage extends StatefulWidget {
  const QuizPage({super.key});
  @override State<QuizPage> createState() => _QuizPageState();
}
class _QuizPageState extends State<QuizPage> {
  final quiz = QuizBrain(); final results = <bool>[]; bool done = false;
  void answer(bool value) => setState(() {results.add(quiz.check(value)); if(!quiz.next()) done = true;});
  void restart() => setState(() {quiz.reset(); results.clear(); done=false;});
  @override Widget build(BuildContext context) => LabScreen(title: 'Quizzler', subtitle: 'LAB 06  •  TRUE OR FALSE', child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    Text('Question ${done ? quiz.total : quiz.index+1} / ${quiz.total}'), const SizedBox(height: 12), LinearProgressIndicator(value: results.length/quiz.total), const SizedBox(height: 24),
    Card(child: Padding(padding: const EdgeInsets.all(30), child: Text(done ? 'Quiz complete!\nScore: ${results.where((x)=>x).length}/${quiz.total}' : quiz.current.text, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall))),
    const SizedBox(height: 20), if(!done) ...[
      FilledButton(style: FilledButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white), onPressed: () => answer(true), child: const Text('True')),
      const SizedBox(height: 12), FilledButton(style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700, foregroundColor: Colors.white), onPressed: () => answer(false), child: const Text('False')),
    ] else FilledButton(onPressed: restart, child: const Text('Play again')),
    const SizedBox(height: 18), Wrap(spacing: 8, children: [for(final correct in results) Icon(correct ? Icons.check_circle : Icons.cancel, color: correct ? Colors.greenAccent : Colors.redAccent)]),
  ]));
}
