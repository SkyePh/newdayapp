import 'package:material_ui/material_ui.dart';
import 'package:forui/forui.dart';
import 'package:newday/database/database_helper.dart';
import 'package:newday/services/habitService.dart';
import 'package:newday/theme/theme.dart';
import 'screens/homeScreen.dart';
import 'screens/goalsScreen.dart';
import 'screens/habitsScreen.dart';
import 'screens/profileScreen.dart';
import 'screens/insightsScreen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // needed before using plugins
  await DatabaseHelper.instance.database;    // creates or opens the DB
  // final db = await DatabaseHelper.instance.database;
  // debugPrint('Database location: ${db.path}');

  //update habits
  await HabitService.rolloverHabits();

  runApp(const Application());
}

class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  bool isLightMode = true;

  //active screen in navabar
  int _selectedIndex = 0;
  //screens
  List<Widget> get _screens => [
    HomeScreen(
      onViewAllHabits: () {
        setState(() {
          _selectedIndex = 1;
        });
      },
    ),
    const HabitsScreen(),
    const GoalsScreen(),
    const InsightsScreen(),
    ProfileScreen(
      isDarkMode: !isLightMode,
      onThemeChanged: (value) {
        setState(() {
          isLightMode = !value;
        });
      },
    ),
  ];

  @override
  Widget build(BuildContext context) => MaterialApp(
    supportedLocales: FLocalizations.supportedLocales,
    localizationsDelegates: const [
      ...FLocalizations.localizationsDelegates,
    ],

    theme: lightTheme.toApproximateMaterialTheme(),
    darkTheme: darkTheme.toApproximateMaterialTheme(),
    themeMode: isLightMode ? ThemeMode.light : ThemeMode.dark,

    builder: (context, child) => FTheme(
      data: Theme.brightnessOf(context) == .light
          ? lightTheme
          : darkTheme,
      child: FToaster(
        child: FTooltipGroup(child: child!),
      ),
    ),

    //main scaffold
    home: Builder(
      builder: (context) => FScaffold(

        //top bar
        header: FHeader(
          title: Image.asset(
            'assets/logos/logo.png',
            height: 64,
            fit: BoxFit.contain,
            alignment: Alignment.centerLeft,
          ),
          suffixes: [
            FHeaderAction(
              icon: const Icon(
                FLucideIcons.plus,
                size: 28,
              ),
              onPress: () {},
            ),
          ],
        ),

        //body (active screen)
        child: IndexedStack(
          index: _selectedIndex,
          children: _screens,
        ),

        //bottom navbar
        footer: FBottomNavigationBar(
          style: const .delta(padding: .value(EdgeInsets.symmetric(vertical: 6))),
          index: _selectedIndex,
          onChange: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          children: const [
            FBottomNavigationBarItem(
              icon: Icon(FLucideIcons.house),
              label: Text('Home'),
            ),
            FBottomNavigationBarItem(
              icon: Icon(FLucideIcons.list),
              label: Text('Habits'),
            ),
            FBottomNavigationBarItem(
              icon: Icon(FLucideIcons.target),
              label: Text('Goals'),
            ),
            FBottomNavigationBarItem(
              icon: Icon(FLucideIcons.chartNoAxesCombined),
              label: Text('Insights'),
            ),
            FBottomNavigationBarItem(
              icon: Icon(FLucideIcons.user),
              label: Text('You'),
            ),
          ],
        ),
      ),
    ),
  );
}

class Example extends StatefulWidget {
  const new({super.key});

  @override
  State<Example> createState() => _ExampleState();
}

class _ExampleState extends State<Example> {
  int _count = 0;

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: .min,
      spacing: 10,
      children: [
        Text('Count: $_count'),
        FButton(
          onPress: () => setState(() => _count++),
          suffix: const Icon(FLucideIcons.chevronsUp),
          child: const Text('Increase'),
        ),
      ],
    ),
  );
}
