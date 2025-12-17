
import 'package:flutter/material.dart';
import 'package:myapp/app/models/habit.dart';

class HabitTrackerScreen extends StatefulWidget {
  const HabitTrackerScreen({super.key});

  @override
  State<HabitTrackerScreen> createState() => _HabitTrackerScreenState();
}

class _HabitTrackerScreenState extends State<HabitTrackerScreen> {
  final List<Habit> _habits = [
    Habit(id: '1', title: 'Read for 15 minutes'),
    Habit(id: '2', title: 'Drink 8 glasses of water', streak: 23, isCompletedToday: true),
    Habit(id: '3', title: 'Exercise for 30 minutes', frequency: HabitFrequency.weekly),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Habits'),
      ),
      body: ListView.builder(
        itemCount: _habits.length,
        itemBuilder: (context, index) {
          final habit = _habits[index];
          return Card(
             margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(habit.title, style: TextStyle(decoration: habit.isCompletedToday ? TextDecoration.lineThrough : TextDecoration.none)),
              subtitle: Text('Streak: ${habit.streak} days'),
              trailing: Checkbox(
                value: habit.isCompletedToday,
                onChanged: (value) {
                  setState(() {
                    habit.isCompletedToday = value!;
                  });
                },
              ),
            ),
          );
        },
      ),
       floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new habit
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
