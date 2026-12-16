import 'package:material_ui/material_ui.dart';

class Habit {
  final String title;
  bool checked;
  int streak;
  final IconData icon;

  Habit({
    required this.title,
    required this.icon,
    this.checked = false,
    this.streak = 0,
  });
}