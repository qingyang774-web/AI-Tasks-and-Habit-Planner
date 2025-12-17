
import 'package:flutter/material.dart';
import 'package:myapp/features/ai_daily_plan/ai_daily_plan_provider.dart';
import 'package:provider/provider.dart';

class AiDailyPlanScreen extends StatelessWidget {
  const AiDailyPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Daily Plan'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () {
                Provider.of<AiDailyPlanProvider>(context, listen: false).generatePlan();
              },
              child: const Text('Generate Plan'),
            ),
            const SizedBox(height: 20),
            Consumer<AiDailyPlanProvider>(
              builder: (context, provider, child) {
                return Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: provider.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : Text(
                            provider.plan.isEmpty
                                ? 'Your personalized plan will appear here.'
                                : provider.plan,
                            style: const TextStyle(fontSize: 16),
                          ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
