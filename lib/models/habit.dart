import 'package:material_ui/material_ui.dart';

class Habit {
  final int? id;
  final String title;
  final bool isGood;
  bool completedToday;
  int streak;
  final IconData icon;

  Habit({
    this.id,
    required this.title,
    required this.icon,
    required this.isGood,
    this.completedToday = false,
    this.streak = 0,
  });
}