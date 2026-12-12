import 'package:flutter/material.dart';

void runLab(String title, Widget home, {Color seed = const Color(0xff2563eb), bool dark = false}) {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, title: title,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: seed,
      brightness: dark ? Brightness.dark : Brightness.light)), home: home));
}

class LabScreen extends StatelessWidget {
  final String title, subtitle;
  final Widget child;
  final List<Widget> actions;
  const LabScreen({super.key, required this.title, required this.subtitle, required this.child, this.actions = const []});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title), actions: actions),
    body: SafeArea(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 580),
      child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(subtitle, style: Theme.of(context).textTheme.bodyLarge), const SizedBox(height: 24), child,
        ],
      )),
    ))),
  );
}
