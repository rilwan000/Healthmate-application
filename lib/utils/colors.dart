import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryBlue = Color(
    0xFF001F9F,
  ); // Darker blue for headers/buttons
  static const Color backgroundBlue = Color(
    0xFF7CA9E8,
  ); // Light blue background
  static const Color cardBlue = Color(
    0xFF99C2FF,
  ); // Slightly lighter for summary cards? Or just use backgroundBlue with opacity
  static const Color textBlue = Color(0xFF2C52E6); // Blue text in cards
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;

  // Gradient for summary cards if needed, but design looks flat or slight gradient.
  // The summary cards have a lighter blue background.
  static const Color summaryCardLight = Color(0xFF8FB8F6);
}
