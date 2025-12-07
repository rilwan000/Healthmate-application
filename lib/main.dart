// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:health_mate/providers/health_record.dart';
import 'package:health_mate/providers/user_provider.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/health_provider.dart';
import '../screens/dashboard_screen.dart';
import '../utils/colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HealthProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'HealthMate',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF001F9F)),
          useMaterial3: true,
          textTheme: GoogleFonts.interTextTheme(),
          primaryColor: AppColors.primaryBlue,
          scaffoldBackgroundColor: AppColors.backgroundBlue,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
          ),
        ),
        home: const DashboardScreen(),
      ),
    );
  }
}
