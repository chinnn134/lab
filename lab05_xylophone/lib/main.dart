import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'lab_ui.dart';
void main() => runLab('Xylophone', const XylophonePage(), seed: Colors.deepPurple, dark: true);
class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});
  @override State<XylophonePage> createState() => _XylophonePageState();
}
class _XylophonePageState extends State<XylophonePage> {
  final players = List.generate(7, (_) => AudioPlayer());
  final notes = ['C', 'D', 'E', 'F', 'G', 'A', 'B'];
  final colors = [Colors.red, Colors.orange, Colors.amber, Colors.green, Colors.cyan, Colors.blue, Colors.purple];
  String active = 'Tap a note';
  Future<void> play(int i) async {
    setState(() => active = 'Playing ${notes[i]}');
    try {await players[i].stop(); await players[i].play(AssetSource('audio/note${i+1}.wav'));}
    catch(e) {if(mounted) setState(() => active = 'Audio error: $e');}
  }
  @override void dispose() {for(final player in players) {player.dispose();} super.dispose();}
  @override Widget build(BuildContext context) => LabScreen(title: 'Xylophone', subtitle: 'LAB 05  •  SEVEN MUSICAL NOTES', child: Column(children: [
    Text(active, style: Theme.of(context).textTheme.titleLarge), const SizedBox(height: 16),
    for(int i=0;i<7;i++) Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: SizedBox(width: 320-i*19.0, height: 49, child: FilledButton(style: FilledButton.styleFrom(backgroundColor: colors[i], foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), onPressed: () => play(i), child: Text('${notes[i]}  •  Note ${i+1}', style: const TextStyle(fontWeight: FontWeight.bold))))),
  ]));
}
