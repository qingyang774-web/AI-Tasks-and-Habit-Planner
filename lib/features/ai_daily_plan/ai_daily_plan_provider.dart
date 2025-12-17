
import 'package:flutter/material.dart';

class AiDailyPlanProvider with ChangeNotifier {
  String _plan = '';
  bool _isLoading = false;

  String get plan => _plan;
  bool get isLoading => _isLoading;

  Future<void> generatePlan() async {
    _isLoading = true;
    notifyListeners();

    // Simulate a network request
    await Future.delayed(const Duration(seconds: 2));

    // In a real app, you would make an API call to a generative AI model here
    _plan = 'Here is your personalized daily plan:\n\n- 8:00 AM: Wake up and drink a glass of water\n- 8:15 AM: Morning exercise\n- 9:00 AM: Start work\n- 12:00 PM: Lunch break\n- 3:00 PM: Take a short break\n- 6:00 PM: Finish work\n- 7:00 PM: Dinner\n- 9:00 PM: Read a book\n- 10:00 PM: Go to bed';

    _isLoading = false;
    notifyListeners();
  }
}
