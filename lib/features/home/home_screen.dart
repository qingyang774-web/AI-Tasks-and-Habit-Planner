
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String userName = "User"; // Replace with actual user name
    final String currentDate = DateFormat.yMMMMd().format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: Text("Good Morning, $userName"),
        actions: [
          IconButton(
            icon: const Icon(Icons.mood),
            onPressed: () => context.go('/mood'),
          ),
          IconButton(
            icon: const Icon(Icons.insights),
            onPressed: () => context.go('/analytics'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentDate,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 20),
            _buildMotivationalQuoteCard(context),
            const SizedBox(height: 20),
            _buildProgressSummary(context),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () => context.go('/ai_plan'),
                child: const Text("Generate Today's Plan"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMotivationalQuoteCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(Icons.lightbulb_outline, size: 40, color: Colors.amber),
            SizedBox(height: 10),
            Text(
              '"The best way to predict the future is to create it."',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "- AI",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressSummary(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildSummaryCard(context, "Tasks Completed", "5", Icons.check_circle_outline, Colors.green),
            _buildSummaryCard(context, "Habit Streak", "12 days", Icons.star_border, Colors.orange),
          ],
        ),
        const SizedBox(height: 16,),
        _buildSummaryCard(context, "Current Mood", "Happy 😊", Icons.sentiment_satisfied_alt, Colors.blue),

      ],
    );
  }

  Widget _buildSummaryCard(BuildContext context, String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, size: 30, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
