import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:newday/models/mood.dart';

class MoodLineChart extends StatelessWidget {
  final List<Mood> entries;

  const MoodLineChart({
    super.key,
    required this.entries,
  });

  //for the line gradient
  static const List<Color> moodColors = [
    Color(0xFFEF5350), //awful
    Color(0xFFF59E42), //sad
    Color(0xFFEAB308), //just ok
    Color(0xFF65B741), //good
    Color(0xFF16C784), //happy
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    final moodGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: moodColors.reversed.toList(),
      stops: const [
        0.0833,
        0.2917,
        0.5,
        0.7083,
        0.9167,
      ],
    );

    const green = Color(0xFF2E7D5B);
    final now = DateTime.now();

    // Generate the last 5 calendar days
    final dates = List.generate(
      5,
          (index) => DateTime(
        now.year,
        now.month,
        now.day - (4 - index),
      ),
    );

    const weekdays = [
      'Mon', 'Tue', 'Wed', 'Thu',
      'Fri', 'Sat', 'Sun',
    ];

    //find the mood entry for each day
    final dailyEntries = dates.map<Mood?>((date) {
      for (final entry in entries) {
        if (entry.date.year == date.year &&
            entry.date.month == date.month &&
            entry.date.day == date.day) {
          return entry;
        }
      }

      return null;
    }).toList();

    //convert to chart coorrds
    final spots = List.generate(5, (index) {
      final entry = dailyEntries[index];

      if (entry == null) {
        return FlSpot.nullSpot;
      }

      return FlSpot(
        index.toDouble(),
        entry.mood.value.toDouble(),
      );
    });

    final todaysEntry = dailyEntries.last;
    final hasEntries = dailyEntries.any(
          (entry) => entry != null,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          //header
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your mood',
                      style: TextStyle(
                        color: colors.foreground,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 2),

                    Text(
                      'Every feeling matters.',
                      style: TextStyle(
                        color: colors.mutedForeground,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              Text(
                'Last 5 days',
                style: TextStyle(
                  color: colors.mutedForeground,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          //chart
          SizedBox(
            height: 190,
            child: LineChart(
              LineChartData(
                minX: -0.15,
                maxX: 4.15,
                minY: 0.6,
                maxY: 5.4,

                //border
                borderData: FlBorderData(
                  show: false,
                ),

                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 1,
                  checkToShowHorizontalLine: (value) {
                    return value >= 1 && value <= 5;
                  },
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: colors.border,
                      strokeWidth: 1,
                      dashArray: [4, 4],
                    );
                  },
                ),

                //axis labels
                titlesData: FlTitlesData(

                  //hide top axis
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: false,
                    ),
                  ),

                  //hide right axis
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: false,
                    ),
                  ),

                  //y
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      reservedSize: 36,
                      getTitlesWidget: (value, meta) {
                        if (value < 1 ||
                            value > 5 ||
                            value != value.roundToDouble()) {
                          return const SizedBox.shrink();
                        }

                        final mood =
                        MoodEnum.values[value.toInt() - 1];

                        return Padding(
                          padding: const EdgeInsets.only(
                            right: 8,
                          ),
                          child: Image.asset(
                            mood.assetPath,
                            width: 24,
                            height: 24,
                            fit: BoxFit.contain,
                          ),
                        );
                      },
                    ),
                  ),

                  //x
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 1,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        if (value < 0 ||
                            value > 4 ||
                            value != value.roundToDouble()) {
                          return const SizedBox.shrink();
                        }

                        final index = value.toInt();
                        final date = dates[index];

                        return Padding(
                          padding: const EdgeInsets.only(
                            top: 10,
                          ),
                          child: Text(
                            index == 4
                                ? 'Today'
                                : weekdays[date.weekday - 1],
                            style: TextStyle(
                              color: colors.mutedForeground,
                              fontSize: 11,
                              fontWeight: index == 4
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                //line
                lineBarsData: [
                  if (hasEntries) ...[

                    //glow behind the main line
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      curveSmoothness: 0.3,
                      preventCurveOverShooting: true,
                      isStrokeCapRound: true,
                      gradientArea: LineChartGradientArea.wholeChart,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: moodColors.reversed
                            .map((color) => color.withValues(alpha: 0.15))
                            .toList(),
                        stops: moodGradient.stops,
                      ),
                      barWidth: 10,
                      dotData: const FlDotData(show: false),
                    ),

                    //line
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      curveSmoothness: 0.3,
                      preventCurveOverShooting: true,
                      isStrokeCapRound: true,

                      gradient: moodGradient,
                      gradientArea: LineChartGradientArea.wholeChart,
                      barWidth: 3.5,

                      shadow: const Shadow(
                        color: Color(0x2265B741),
                        blurRadius: 8,
                        offset: Offset(0, 0),
                      ),

                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (
                            spot,
                            percent,
                            barData,
                            index,
                            ) {
                          final moodColor =
                          moodColors[spot.y.round() - 1];

                          return FlDotCirclePainter(
                            radius: 4.5,
                            color: colors.background,
                            strokeWidth: 2.5,
                            strokeColor: moodColor,
                          );
                        },
                      ),

                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            const Color(0xFF16C784)
                                .withValues(alpha: 0.12),
                            const Color(0xFFEAB308)
                                .withValues(alpha: 0.05),
                            const Color(0xFFEF5350)
                                .withValues(alpha: 0.01),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],

                //disable numerical tooltips
                lineTouchData: const LineTouchData(
                  enabled: false,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          //divider
          Container(
            height: 1,
            color: colors.border,
          ),

          const SizedBox(height: 12),

          //todays mood
          Row(
            children: [
              todaysEntry != null
                  ? Image.asset(
                todaysEntry.mood.assetPath,
                width: 36,
                height: 36,
                fit: BoxFit.contain,
              )
                  : Icon(
                FLucideIcons.smile,
                size: 36,
                color: colors.mutedForeground,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today's mood",
                      style: TextStyle(
                        color: colors.mutedForeground,
                        fontSize: 12,
                      ),
                    ),

                    Text(
                      todaysEntry?.mood.label ??
                          'Not logged yet',
                      style: TextStyle(
                        color: colors.foreground,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}