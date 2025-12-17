
import 'package:flutter/material.dart';
import 'package:myapp/app/models/mood.dart';

class MoodTrackingScreen extends StatefulWidget {
  const MoodTrackingScreen({super.key});

  @override
  State<MoodTrackingScreen> createState() => _MoodTrackingScreenState();
}

class _MoodTrackingScreenState extends State<MoodTrackingScreen> {
  final List<Mood> _moods = [
    Mood(id: '1', status: MoodStatus.happy, date: DateTime.now()),
    Mood(id: '2', status: MoodStatus.neutral, date: DateTime.now().subtract(const Duration(days: 1))),
    Mood(id: '3', status: MoodStatus.stressed, date: DateTime.now().subtract(const Duration(days: 2))),
  ];

  void _addMood(MoodStatus status) {
    setState(() {
      _moods.insert(0, Mood(id: DateTime.now().toString(), status: status, date: DateTime.now()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood Tracker'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildMoodButton(context, MoodStatus.happy, '😊', Colors.green),
                _buildMoodButton(context, MoodStatus.neutral, '😐', Colors.blue),
                _buildMoodButton(context, MoodStatus.stressed, '😫', Colors.red),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: _moods.length,
              itemBuilder: (context, index) {
                final mood = _moods[index];
                return ListTile(
                  leading: Text(mood.status == MoodStatus.happy ? '😊' : mood.status == MoodStatus.neutral ? '😐' : '😫', style: const TextStyle(fontSize: 24),),
                  title: Text('You felt ${mood.status.name}'),
                  subtitle: Text(mood.date.toString()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodButton(BuildContext context, MoodStatus status, String emoji, Color color) {
    return Column(
      children: [
        IconButton(
          icon: Text(emoji, style: const TextStyle(fontSize: 40)),
          onPressed: () => _addMood(status),
          iconSize: 50,
        ),
        Text(status.name)
      ],
    );
  }
}
