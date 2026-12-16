import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:newday/models/habit.dart';

//this is a habit
class HabitCard extends StatelessWidget {
  final Habit habit;
  final VoidCallback onToggle;

  const HabitCard({
    super.key,
    required this.habit,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    const green = Color(0xFF2E7D5B);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.background,
      ),
      child: Row(
        children: [
          //icon
          AnimatedOpacity(
            opacity: habit.checked ? 0.4 : 1.0,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOut,
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: green.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                habit.icon,
                color: green,
                size: 23,
              ),
            ),
          ),

          const SizedBox(width: 12),

          //habit
          Expanded(
            child: AnimatedOpacity(
              opacity: habit.checked ? 0.4 : 1.0,
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeInOut,
              child: Row(
                children: [

                  //crossout animation
                  Flexible(
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        begin: 0,
                        end: habit.checked ? 1.0 : 0.0,
                      ),
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeInOut,
                      builder: (context, value, child) {
                        return Stack(
                          children: [
                            Text(
                              habit.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colors.foreground,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Positioned.fill(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: FractionallySizedBox(
                                  widthFactor: value,
                                  child: Container(
                                    height: 1.5,
                                    color: colors.foreground,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 8),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 24,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFFA726).withValues(alpha: 0.35),
                              blurRadius: 12,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Image.asset(
                          'assets/photos/flameIcon.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '${habit.streak}',
                        style: const TextStyle(
                          color: Color(0xFFE08A32),
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 12),

          //check
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: habit.checked
                    ? green
                    : Colors.transparent,
                border: Border.all(
                  color: habit.checked
                      ? green
                      : colors.mutedForeground.withValues(alpha: 0.4),
                  width: 1.5,
                ),
              ),
              child: habit.checked
                  ? const Icon(
                FLucideIcons.check,
                color: Colors.white,
                size: 16,
              )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}