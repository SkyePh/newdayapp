import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:newday/data/habits.dart';
import 'package:newday/models/habit.dart';
import 'package:newday/widgets/habitWidgets/habitCard.dart';


//this is the homescreen habits section
class TodayHabits extends StatefulWidget {
  final VoidCallback onViewAll;

  const TodayHabits({
    super.key,
    required this.onViewAll,
  });

  @override
  State<TodayHabits> createState() => _TodayHabitsState();
}

class _TodayHabitsState extends State<TodayHabits> {
  final Set<Habit> animatingHabits = {};

  Future<void> completeHabit(Habit habit) async {
    if (habit.completedToday) return;

    setState(() {
      animatingHabits.add(habit);
      habit.completedToday = true;
      habit.streak++;
    });

    await Future.delayed(const Duration(milliseconds: 400));

    if (!mounted) return;

    setState(() {
      animatingHabits.remove(habit);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    final uncheckedHabits = habits
        .where((habit) => !habit.completedToday)
        .toList();

    final displayedHabits = habits
        .where((habit) =>
    !habit.completedToday || animatingHabits.contains(habit))
        .take(2)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        //if emtpy
        if (displayedHabits.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            child: const Column(
              children: [
                Icon(
                  FLucideIcons.circleCheck,
                  color: Color(0xFF2E7D5B),
                  size: 32,
                ),
                SizedBox(height: 8),
                Text(
                  "You're all done for today!",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

        //unchecked habits
        ...displayedHabits.map(
              (habit) => Padding(
            key: ValueKey(habit.title),
            padding: const EdgeInsets.only(bottom: 10),
            child: HabitCard(
              habit: habit,
              onToggle: () => completeHabit(habit),
            ),
          ),
        ),

        const SizedBox(height: 4),

        //view all
        FButton(
          variant: FButtonVariant.outline,
          onPress: widget.onViewAll,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'View all habits',
                style: TextStyle(
                  color: Color(0xFF2E7D5B),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 8),
              Icon(
                FLucideIcons.arrowRight,
                size: 16,
              ),
            ],
          ),
        ),
      ],
    );
  }
}