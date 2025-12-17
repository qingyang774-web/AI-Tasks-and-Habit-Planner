
enum MoodStatus { happy, neutral, stressed }

class Mood {
  final String id;
  final MoodStatus status;
  final DateTime date;

  Mood({
    required this.id,
    required this.status,
    required this.date,
  });
}
