import 'package:material_ui/material_ui.dart';
import 'package:forui/assets.dart';
import 'habit_icons.dart';

class Habit {
  final int? id;
  final String title;
  final bool isGood;
  bool completedToday;
  int streak;
  final String iconName;
  DateTime day; //what day completedToday belongs to

  Habit({
    this.id,
    required this.title,
    required this.iconName,
    required this.isGood,
    this.completedToday = false,
    this.streak = 0,
    DateTime? day,
  }) : day = day ?? DateTime.now();

  IconData get icon => habitIcons[iconName] ?? FLucideIcons.circle;

  //tapping the habit
  Habit toggled() {
    if (isGood) {
      final newStreak = completedToday ? streak - 1 : streak + 1; //-1 if already completed and fam tappin it again
      return copyWith(streak: newStreak < 0 ? 0 : newStreak, completedToday: !completedToday,);
    }
    //a bad habit stays checked until the next day.
    return completedToday ? this : copyWith(streak: 0, completedToday: true,);
  }

  //at midnight check the habits and update them accordingly
  Habit rolledOver(DateTime now) {
    // UTC avoids errors when the clocks change.
    final days = DateTime.utc(now.year, now.month, now.day)
        .difference(DateTime.utc(day.year, day.month, day.day))
        .inDays;
    if (days <= 0) return this;

    final int newStreak;
    if (isGood) {
      //if good and checked uncheck it. if not checked streak zeros (when checked it adds 1)
      newStreak = completedToday && days == 1 ? streak : 0;
    } else {
      //if bad and checked, uncheck it, if not checked streak +1  (when checked it zeros)
      newStreak = streak + (completedToday ? days - 1 : days);
    }
    return copyWith(streak: newStreak, completedToday: false, day: now,);
  }

  //prepare object to send to db
  Map<String, Object?> toMap() => {
    'id': id,
    'title': title,
    'is_good': isGood ? 1 : 0,
    'icon': iconName,
    'streak': streak,
    'completed_today': completedToday ? 1 : 0,
    'day': day.toIso8601String().substring(0, 10),
  };

  //prepare object after retreived from db
  factory Habit.fromMap(Map<String, Object?> map) => Habit(
    id: map['id'] as int,
    title: map['title'] as String,
    isGood: map['is_good'] == 1,
    iconName: map['icon'] as String,
    streak: map['streak'] as int,
    completedToday: map['completed_today'] == 1,
    day: DateTime.parse(map['day'] as String),
  );

  //copy the object to push to db and only give the changes rather than writing every attribute.
  //if given a variable it stores the value provided (right of the ??) if not it stores the value left of the ?? (the original)
  Habit copyWith({String? title, int? streak, String? iconName, bool? completedToday, DateTime? day,}) => Habit(
    id: id,
    title: title ?? this.title,
    isGood: isGood,
    iconName: iconName ?? this.iconName,
    streak: streak ?? this.streak,
    completedToday: completedToday ?? this.completedToday,
    day: day ?? this.day,
  );
}