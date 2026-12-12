import 'package:flutter/material.dart';
import 'lab_ui.dart';
import 'story_brain.dart';
void main() => runLab('Destini', const StoryPage(), seed: const Color(0xffdb9744), dark: true);
class StoryPage extends StatefulWidget {
  const StoryPage({super.key});
  @override State<StoryPage> createState() => _StoryPageState();
}
class _StoryPageState extends State<StoryPage> {
  final story = StoryBrain();
  @override Widget build(BuildContext context) {
    final node = story.current;
    return LabScreen(title: 'Destini', subtitle: 'LAB 07  •  CHOOSE YOUR OWN ADVENTURE', actions: [IconButton(onPressed: () => setState(story.restart), icon: const Icon(Icons.refresh), tooltip: 'Restart')], child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Icon(Icons.forest, size: 100, color: Color(0xffdb9744)), const SizedBox(height: 20),
      Text(node.title, style: Theme.of(context).textTheme.headlineMedium), const SizedBox(height: 16),
      Text(node.text, style: const TextStyle(fontSize: 20, height: 1.5)), const SizedBox(height: 30),
      if(node.choices.isEmpty) FilledButton(onPressed: () => setState(story.restart), child: const Text('Start again')),
      for(final choice in node.choices) Padding(padding: const EdgeInsets.only(bottom: 12), child: OutlinedButton(onPressed: () => setState(() => story.choose(choice.next)), child: Padding(padding: const EdgeInsets.all(12), child: Text(choice.label, textAlign: TextAlign.center)))),
    ]));
  }
}
