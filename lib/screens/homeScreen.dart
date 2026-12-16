import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:newday/data/constants/quotes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newday/widgets/habitWidgets/todaysHabits.dart';
import 'package:newday/data/moods.dart';
import 'package:newday/widgets/charts/moodLineChart.dart';


class HomeScreen extends StatelessWidget {
  final VoidCallback onViewAllHabits;

  const HomeScreen({
    super.key,
    required this.onViewAllHabits,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final now = DateTime.now();
    final isDark = colors.background.computeLuminance() < 0.5;

    //get todays quote
    final String dailyQuote = quotes[
      DateTime.utc(now.year, now.month, now.day)
        .difference(DateTime.utc(2026, 1, 1))
        .inDays % quotes.length
    ];

    //quote card colors
    final textColor = isDark
        ? const Color(0xFFE6F0E7)
        : const Color(0xFF243C2D);

    final secondaryColor = isDark
        ? const Color(0xFF98B5A4)
        : const Color(0xFF687D66);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          //welcome section
          Text(
            'Welcome back, Emily',
            style: TextStyle(
              color: colors.foreground,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            'Hopefully today will be a good one! ☀️',
            style: TextStyle(
              color: colors.mutedForeground,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),

          const SizedBox(height: 24),

          Container(
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage(
                  isDark
                      ? 'assets/photos/quoteCardBackgroundDark.png'
                      : 'assets/photos/quoteCardBackground.png',
                ),
                fit: BoxFit.cover,
                alignment: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                //card content
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Daily quote',
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'For some inspiration',
                                  style: TextStyle(
                                    color: secondaryColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            FLucideIcons.quote,
                            size: 22,
                            color: secondaryColor.withValues(alpha: 0.4),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Padding(
                        padding: const EdgeInsets.only(
                          left: 4,
                          right: 8,
                        ),
                        child: Text(
                          '“$dailyQuote”',
                          style: GoogleFonts.playfairDisplay(
                            color: textColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.italic,
                            letterSpacing: -0.3,
                            height: 1.4,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          Text(
            "Don't forget your habits!",
            style: TextStyle(
              color: colors.foreground,
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            'Small steps towards a better you.',
            style: TextStyle(
              color: colors.mutedForeground,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 16),

          //habit section
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: TodayHabits(
              onViewAll: onViewAllHabits,
            ),
          ),

          const SizedBox(height: 28),

          Text(
            "Remember to log today's mood!",
            style: TextStyle(
              color: colors.foreground,
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),

          const SizedBox(height: 16),

          MoodLineChart(
            entries: moodEntries,
          ),
        ],
      ),
    );
  }
}