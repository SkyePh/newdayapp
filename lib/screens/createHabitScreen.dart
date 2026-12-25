import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:newday/database/database_helper.dart';
import 'package:newday/models/habit/habit.dart';
import 'package:newday/models/habit/habit_icons.dart';

class CreateHabitScreen extends StatefulWidget {
  const CreateHabitScreen({super.key});

  @override
  State<CreateHabitScreen> createState() =>
      _CreateHabitScreenState();
}

class _CreateHabitScreenState extends State<CreateHabitScreen> {
  final TextEditingController nameController =
  TextEditingController();

  bool isGood = true;
  bool isSaving = false;

  String? selectedIconName;
  String selectedCategory = 'Health & wellbeing';

  @override
  void initState() {
    super.initState();

    if (createHabitFormIcons.isNotEmpty) {
      selectedIconName = createHabitFormIcons.keys.first;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  //push
  Future<void> saveHabit() async {
    final title = nameController.text.trim();

    if (title.isEmpty || selectedIconName == null) {
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      final habit = Habit(
        title: title,
        isGood: isGood,
        iconName: selectedIconName!,
        completedToday: false,
        streak: 0,
        day: DateTime.now(),
      );

      await DatabaseHelper.instance.createHabit(habit);

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to create habit: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    final categoryIcons = createHabitFormCategories[selectedCategory] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('New Habit'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //introduction
              const Text(
                'Create a habit',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Small changes lead to big results.',
                style: TextStyle(
                  color: colors.mutedForeground,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 28),

              //habit name
              const Text(
                'Habit name',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: nameController,
                textCapitalization:
                TextCapitalization.sentences,
                maxLength: 40,
                decoration: const InputDecoration(
                  hintText: 'e.g. Drink 2 litres of water',
                  border: OutlineInputBorder(),
                  counterText: '',
                ),
              ),

              const SizedBox(height: 24),

              //habit type
              const Text(
                'Habit type',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child: _typeButton(
                      title: 'Building',
                      subtitle: 'Good habit',
                      icon: FLucideIcons.trendingUp,
                      color: const Color(0xFF2E7D5B),
                      selected: isGood,
                      onTap: () {
                        setState(() {
                          isGood = true;
                        });
                      },
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _typeButton(
                      title: 'Cutting',
                      subtitle: 'Bad habit',
                      icon: FLucideIcons.trendingDown,
                      color: const Color(0xFFD9534F),
                      selected: !isGood,
                      onTap: () {
                        setState(() {
                          isGood = false;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              //icon picker
              const Text(
                'Choose an icon',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 12),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: createHabitFormCategories.keys.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(
                          category,
                          style: const TextStyle(fontSize: 11),
                        ),
                        selected: selectedCategory == category,
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        labelPadding: const EdgeInsets.symmetric(horizontal: 3),
                        onSelected: (selected) {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categoryIcons.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final iconName = categoryIcons[index];
                  final icon = createHabitFormIcons[iconName]!;

                  final isSelected = selectedIconName == iconName;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIconName = iconName;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF2E7D5B).withOpacity(0.15)
                            : Colors.grey.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF2E7D5B)
                              : Colors.transparent,
                        ),
                      ),
                      child: Icon(
                        icon,
                        color: isSelected
                            ? const Color(0xFF2E7D5B)
                            : null,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 36),

              //save button
              FButton(
                onPress: isSaving ? null : saveHabit,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (isSaving)
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                    else
                      const Icon(
                        FLucideIcons.plus,
                        size: 18,
                      ),

                    const SizedBox(width: 8),

                    Text(
                      isSaving ? 'Creating...' : 'Create habit',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //type
  Widget _typeButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final colors = context.theme.colors;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.10)
              : colors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? color : colors.border,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),

            const SizedBox(height: 12),

            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              subtitle,
              style: TextStyle(
                color: colors.mutedForeground,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
