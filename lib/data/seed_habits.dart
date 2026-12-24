import '../models/habit/habit.dart';

final List<Habit> seedHabits = [
  Habit(
    title: 'Develop my app',
    iconName: 'code-xml',
    isGood: true,
    streak: 5,
  ),
  Habit(
    title: 'Read my book',
    iconName: 'bookOpen',
    isGood: true,
    streak: 3,
  ),
  Habit(
    title: 'Exercise',
    iconName: 'dumbbell',
    isGood: true,
    streak: 2,
  ),
  Habit(
    title: 'Stop smoking',
    iconName: 'cigaretteOff',
    isGood: false,
    streak: 197,
  ),
  Habit(
    title: 'No fast food',
    iconName: 'hamburger',
    isGood: true,
    streak: 7,
  ),
];
