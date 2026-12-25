import '../database/database_helper.dart';
import '../models/habit/habit.dart';

class HabitService {
  static Future<void> rolloverHabits() async {
    final habits = await DatabaseHelper.instance.getHabits();

    final now = DateTime.now();

    for (final habit in habits) {
      //skip habits that where updated today
      final isToday =
          habit.day.year == now.year &&
              habit.day.month == now.month &&
              habit.day.day == now.day;

      if (isToday) continue;

      //run rollover
      final updatedHabit = habit.rolledOver(now);

      //push
      await DatabaseHelper.instance.updateHabit(updatedHabit);
    }
  }
}
