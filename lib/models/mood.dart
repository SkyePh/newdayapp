enum MoodEnum {
  awful(1, 'Awful', 'assets/photos/mood1.png'),
  sad(2, 'Sad', 'assets/photos/mood2.png'),
  justOkay(3, 'Just Okay', 'assets/photos/mood3.png'),
  good(4, 'Good', 'assets/photos/mood4.png'),
  happy(5, 'Happy', 'assets/photos/mood5.png');

  final int value;
  final String label;
  final String assetPath;

  const MoodEnum(this.value, this.label, this.assetPath);
}

class Mood {
  //mood
  final DateTime date;
  final MoodEnum mood;

  //questions
  final String happyMoment;
  final String challengingMoment;
  final String tomorrowReflection;

  const Mood({
    required this.date,
    required this.mood,
    this.happyMoment = '',
    this.challengingMoment = '',
    this.tomorrowReflection = '',
  });
}