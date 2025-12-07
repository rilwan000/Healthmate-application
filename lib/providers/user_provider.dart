import 'package:flutter/material.dart';
import 'package:health_mate/database/database_helper.dart';
import 'package:health_mate/model/bmi_history.dart';
import 'package:health_mate/model/user_profile.dart';
import 'package:intl/intl.dart';

class UserProvider with ChangeNotifier {
  UserProfile? _userProfile;
  List<BMIHistory> _bmiHistory = [];
  bool _isLoading = false;

  UserProfile? get userProfile => _userProfile;
  List<BMIHistory> get bmiHistory => _bmiHistory;
  bool get isLoading => _isLoading;

  Future<void> fetchUserProfile() async {
    _isLoading = true;
    notifyListeners();
    _userProfile = await DatabaseHelper.instance.getUserProfile();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveUserProfile(UserProfile userProfile) async {
    if (_userProfile == null) {
      _userProfile = await DatabaseHelper.instance.createUserProfile(
        userProfile,
      );
    } else {
      // Ensure the ID is preserved when updating
      final updatedProfile = UserProfile(
        id: _userProfile!.id,
        name: userProfile.name,
        age: userProfile.age,
        gender: userProfile.gender,
        height: userProfile.height,
        weight: userProfile.weight,
        targetWeight: userProfile.targetWeight,
        activityLevel: userProfile.activityLevel,
      );
      await DatabaseHelper.instance.updateUserProfile(updatedProfile);
      _userProfile = updatedProfile;
    }

    // Auto-calculate and save BMI
    await _calculateAndSaveBMI(_userProfile!);

    notifyListeners();
  }

  Future<void> _calculateAndSaveBMI(UserProfile user) async {
    final double heightM = user.height / 100;
    if (heightM > 0) {
      final double bmi = user.weight / (heightM * heightM);

      final bmiHistory = BMIHistory(
        date: DateFormat('yyyy-MM-dd').format(DateTime.now()),
        bmi: double.parse(bmi.toStringAsFixed(2)),
        weight: user.weight,
      );

      await addBMIHistory(bmiHistory);
    }
  }

  Future<void> fetchBMIHistory() async {
    _bmiHistory = await DatabaseHelper.instance.readAllBMIHistory();
    notifyListeners();
  }

  Future<void> addBMIHistory(BMIHistory history) async {
    await DatabaseHelper.instance.createBMIHistory(history);
    await fetchBMIHistory();
  }
}
