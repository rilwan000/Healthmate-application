import 'package:flutter/material.dart';
import 'package:health_mate/model/health_record.dart';
import 'package:intl/intl.dart';
import '../database/database_helper.dart';

class HealthProvider with ChangeNotifier {
  List<HealthRecord> _records = [];
  bool _isLoading = false;

  List<HealthRecord> get records => _records;
  bool get isLoading => _isLoading;

  Future<void> fetchRecords() async {
    _isLoading = true;
    notifyListeners();
    _records = await DatabaseHelper.instance.readAllRecords();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addRecord(HealthRecord record) async {
    await DatabaseHelper.instance.create(record);
    await fetchRecords();
  }

  Future<void> updateRecord(HealthRecord record) async {
    await DatabaseHelper.instance.update(record);
    await fetchRecords();
  }

  Future<void> deleteRecord(int id) async {
    await DatabaseHelper.instance.delete(id);
    await fetchRecords();
  }

  Map<String, dynamic> getTodaySummary() {
    int totalSteps = 0;
    int totalCalories = 0;
    int totalWater = 0; // in ml

    final now = DateTime.now();
    final formatter = DateFormat('dd/MM/yyyy');
    final todayDate = formatter.format(now);

    for (var record in _records) {
      if (record.date == todayDate) {
        totalSteps += record.steps;
        totalCalories += record.calories;
        totalWater += record.waterIntake;
      }
    }

    return {
      'steps': totalSteps,
      'calories': totalCalories,
      'water': totalWater,
    };
  }

  List<Map<String, dynamic>> getWeeklySummary() {
    final List<Map<String, dynamic>> summary = [];
    final now = DateTime.now();
    final formatter = DateFormat('dd/MM/yyyy');

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dateString = formatter.format(date);
      final dayName = DateFormat('E').format(date); // Mon, Tue...

      int steps = 0;
      int calories = 0;

      for (var record in _records) {
        if (record.date == dateString) {
          steps += record.steps;
          calories += record.calories;
        }
      }

      summary.add({
        'day': dayName,
        'date': dateString,
        'steps': steps,
        'calories': calories,
      });
    }
    return summary;
  }
}



