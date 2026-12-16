import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  //reminder settings for notifications
  bool habitReminders = true;

  TimeOfDay dailyCheckInTime = const TimeOfDay(
    hour: 21,
    minute: 0,
  );

  String startOfWeek = 'Monday';


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //name and pic of user
          const Row(
            children: [
              CircleAvatar(
                radius: 35,
                backgroundImage: NetworkImage(
                  'https://m.media-amazon.com/images/M/MV5BNmU0NzVhN2MtY2RkNC00ZDY5LTlkZDAtYTRmNDM2MzU2NmZmXkEyXkFqcGc@._V1_.jpg',
                ),
              ),
              SizedBox(width: 16),
              Text(
                'Captain Israel',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 36),
          //settings
          //appearance
          const Text(
            'Appearance',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          FTileGroup(
            children: [
              FTile(
                prefix: Icon(
                  FLucideIcons.moon,
                  size: 20,
                ),
                title: const Text('Dark Mode'),
                suffix: FSwitch(
                  value: widget.isDarkMode,
                  onChange: widget.onThemeChanged,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          //reminders
          const Text(
            'Reminders',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          FTileGroup(
            children: [
              FTile(
                prefix: const Icon(FLucideIcons.bell),
                title: const Text('Habit Reminders'),
                subtitle: const Text('Get reminded to complete habits'),
                suffix: FSwitch(
                  value: habitReminders,
                  onChange: (value) {
                    setState(() {
                      habitReminders = value;
                    });
                  },
                ),
              ),
              FTile(
                prefix: const Icon(FLucideIcons.alarmClock),
                title: const Text('Daily Check-in'),
                subtitle: const Text('Choose your daily reminder time'),
                details: Text(
                  dailyCheckInTime.format(context),
                ),
                onPress: () async {
                  final selectedTime = await showTimePicker(
                    context: context,
                    initialTime: dailyCheckInTime,
                  );

                  if (selectedTime != null) {
                    setState(() {
                      dailyCheckInTime = selectedTime;
                    });
                  }
                },
              ),
              FTile(
                prefix: const Icon(FLucideIcons.calendarDays),
                title: const Text('Start of Week'),
                subtitle: const Text('Choose the first day of the week'),
                details: Text(startOfWeek),
                onPress: () {
                  setState(() {
                    startOfWeek =
                    startOfWeek == 'Monday' ? 'Sunday' : 'Monday';
                  });
                },
              ),
            ],
          ),

          const SizedBox(height: 28),

          //about
          const SizedBox(height: 28),

          const Text(
            'About',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          FTileGroup(
            children: [
              FTile(
                prefix: const Icon(FLucideIcons.info),
                title: const Text('About NewDay'),
                details: const Text('v0.0.1'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
