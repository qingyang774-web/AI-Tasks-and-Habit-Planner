
enum HabitFrequency { daily, weekly }

class Habit {
  final String id;
  final String title;
  final HabitFrequency frequency;
  int streak;
  bool isCompletedToday;

  Habit({
    required this.id,
    required this.title,
    this.frequency = HabitFrequency.daily,
    this.streak = 0,
    this.isCompletedToday = false,
  });
}
