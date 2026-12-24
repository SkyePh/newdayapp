import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:newday/database/database_helper.dart';
import 'package:newday/models/habit/habit.dart';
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
  //habits list
  List<Habit> habits = [];

  final Set<int> animatingHabits = {};

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadHabits();
  }

  //get
  Future<void> loadHabits() async {
    final loadedHabits = await DatabaseHelper.instance.getHabits();

    if (!mounted) return;

    setState(() {
      habits = loadedHabits;
      isLoading = false;
    });
  }

  //complete a habit
  Future<void> completeHabit(Habit habit) async {
    if (habit.completedToday) return;

    final updatedHabit = habit.copyWith(
      completedToday: true,
      streak: habit.isGood ? habit.streak + 1 : 0,
      day: DateTime.now(),
    );

    setState(() {
      animatingHabits.add(habit.id!);

      final index = habits.indexOf(habit);
      habits[index] = updatedHabit;
    });

    //push
    final result = await DatabaseHelper.instance.updateHabit(updatedHabit);

    print('Updated habit ID: ${updatedHabit.id}');
    print('Database rows affected: $result');

    //completion animation wait
    await Future.delayed(const Duration(milliseconds: 400));

    if (!mounted) return;

    setState(() {
      animatingHabits.remove(habit.id!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final displayedHabits = habits
        .where((habit) =>
    !habit.completedToday ||
        animatingHabits.contains(habit.id))
        .take(2)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        //loading the data from db
        if (isLoading)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          )

        //all habits completed
        else if (displayedHabits.isEmpty)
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
          )

        //display unchecked habits
        else
          ...displayedHabits.map(
                (habit) => Padding(
              key: ValueKey(habit.id),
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
