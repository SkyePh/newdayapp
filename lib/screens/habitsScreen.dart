import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:newday/database/database_helper.dart';
import 'package:newday/models/habit/habit.dart';
import 'package:newday/screens/createHabitScreen.dart';
import 'package:newday/widgets/habitWidgets/habitCard.dart';

class HabitsScreen extends StatefulWidget {
  const HabitsScreen({super.key});

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  List<Habit> habits = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadHabits();
  }

  //get
  Future<void> loadHabits() async {
    final loadedHabits =
    await DatabaseHelper.instance.getHabits();

    if (!mounted) return;

    setState(() {
      habits = loadedHabits;
      isLoading = false;
    });
  }

  //toggle habit
  Future<void> toggleHabit(Habit habit) async {
    final updatedHabit = habit.toggled();

    if (identical(updatedHabit, habit)) return;

    setState(() {
      final index = habits.indexOf(habit);
      habits[index] = updatedHabit;
    });

    await DatabaseHelper.instance.updateHabit(updatedHabit);
  }

  @override
  Widget build(BuildContext context) {
    final goodHabits =
    habits.where((habit) => habit.isGood).toList();

    final badHabits =
    habits.where((habit) => !habit.isGood).toList();

    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? const Center(
          child: CircularProgressIndicator(),
        )
            : SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.stretch,
            children: [
              //header
              const Text(
                'My Habits',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 24),

              //building habits
              _buildSection(
                title: 'Building habits',
                habits: goodHabits,
              ),

              const SizedBox(height: 28),

              //cutting habits
              _buildSection(
                title: 'Cutting habits',
                habits: badHabits,
              ),

              const SizedBox(height: 24),

              //create habit
              FButton(
                onPress: createHabit,
                child: const Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Icon(
                      FLucideIcons.plus,
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Text('Create new habit'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //build habit section
  Widget _buildSection({
    required String title,
    required List<Habit> habits,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 12),

        if (habits.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text(
              'No habits yet.',
              textAlign: TextAlign.center,
            ),
          )
        else
          ...habits.map(
                (habit) => Padding(
              key: ValueKey(habit.id),
              padding: const EdgeInsets.only(bottom: 10),
              child: HabitCard(
                habit: habit,
                onToggle: () => toggleHabit(habit),
              ),
            ),
          ),
      ],
    );
  }

  //create new habit
  Future<void> createHabit() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => const CreateHabitScreen(),
      ),
    );

    if (result == true) {
      loadHabits();
    }
  }
}
