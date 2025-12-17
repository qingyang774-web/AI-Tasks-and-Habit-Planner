
enum TaskPriority { low, medium, high }

class Task {
  final String id;
  final String title;
  final String description;
  final TaskPriority priority;
  final DateTime deadline;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.priority = TaskPriority.medium,
    required this.deadline,
    this.isCompleted = false,
  });
}
