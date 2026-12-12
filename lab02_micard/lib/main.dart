import 'package:flutter/material.dart';
import 'lab_ui.dart';

void main() =>
    runLab('MiCard', const ProfilePage(), seed: const Color(0xff087f75));

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  // Replace these sample values and avatar with your own before submission.
  static const name = 'Nguyễn Tố Trinh';
  static const role = 'FLUTTER DEVELOPER';
  static const phone = '0708112044';
  static const email = 'trinhntt.23ite@vku.udn.vn';
  Widget info(IconData icon, String label, String value) => Card(
      child: ListTile(
          leading: Icon(icon), title: Text(label), subtitle: Text(value)));
  @override
  Widget build(BuildContext context) => LabScreen(
      title: 'MiCard',
      subtitle: 'LAB 02  •  PERSONAL PROFILE',
      child: Column(children: [
        const SizedBox(height: 12),
        const CircleAvatar(radius: 64, child: Icon(Icons.person, size: 68)),
        const SizedBox(height: 20),
        Text(name,
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const Text(role, style: TextStyle(letterSpacing: 3)),
        const SizedBox(height: 24),
        info(Icons.phone_outlined, 'Phone', phone),
        info(Icons.email_outlined, 'Email', email),
        info(Icons.school_outlined, 'University',
            'Vietnam–Korea University of ICT'),
        info(Icons.code, 'Major', 'Information Technology'),
      ]));
}
