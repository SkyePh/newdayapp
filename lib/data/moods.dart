import 'package:newday/models/mood.dart';

DateTime daysAgo(int days) {
  final now = DateTime.now();

  return DateTime(
    now.year,
    now.month,
    now.day - days,
  );
}

final List<Mood> moodEntries = [
  Mood(
    date: daysAgo(4),
    mood: MoodEnum.good,
  ),
  Mood(
    date: daysAgo(3),
    mood: MoodEnum.sad,
  ),
  Mood(
    date: daysAgo(2),
    mood: MoodEnum.justOkay,
  ),
  Mood(
    date: daysAgo(1),
    mood: MoodEnum.happy,
  ),
  Mood(
    date: daysAgo(0),
    mood: MoodEnum.good,
    happyMoment: 'Spent time with friends.',
    challengingMoment: 'Had a stressful morning.',
    tomorrowReflection: 'Make more time for myself.',
  ),
];