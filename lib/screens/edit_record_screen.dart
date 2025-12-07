import 'package:flutter/material.dart';
import 'package:health_mate/model/health_record.dart';
import 'package:health_mate/providers/health_record.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../utils/colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import 'package:google_fonts/google_fonts.dart';

class EditRecordScreen extends StatefulWidget {
  final HealthRecord record;

  const EditRecordScreen({super.key, required this.record});

  @override
  State<EditRecordScreen> createState() => _EditRecordScreenState();
}

class _EditRecordScreenState extends State<EditRecordScreen> {
  late TextEditingController _dateController;
  late TextEditingController _stepsController;
  late TextEditingController _caloriesController;
  late TextEditingController _waterController;
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _dateController = TextEditingController(text: widget.record.date);
    _stepsController = TextEditingController(
      text: widget.record.steps.toString(),
    );
    _caloriesController = TextEditingController(
      text: widget.record.calories.toString(),
    );
    _waterController = TextEditingController(
      text: widget.record.waterIntake.toString(),
    );
    _noteController = TextEditingController(text: widget.record.note ?? '');
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateFormat('dd/MM/yyyy').parse(widget.record.date),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void _updateRecord() {
    final updatedRecord = HealthRecord(
      id: widget.record.id,
      date: _dateController.text,
      steps: int.tryParse(_stepsController.text) ?? 0,
      calories: int.tryParse(_caloriesController.text) ?? 0,
      waterIntake: int.tryParse(_waterController.text) ?? 0,
      type: widget.record.type,
      amount: widget.record.amount,
      note: _noteController.text.isEmpty ? null : _noteController.text,
    );

    Provider.of<HealthProvider>(
      context,
      listen: false,
    ).updateRecord(updatedRecord);
    Navigator.pop(context);
  }

  void _deleteRecord() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'DELETE CONFIRMATION',
          style: GoogleFonts.inter(
            color: AppColors.primaryBlue,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        content: Text(
          'Are you sure Delete This Record?',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(color: AppColors.textBlue),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade100,
              elevation: 0,
            ),
            child: Text(
              'Cancel',
              style: GoogleFonts.inter(color: AppColors.primaryBlue),
            ),
          ),
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed: () {
              Provider.of<HealthProvider>(
                context,
                listen: false,
              ).deleteRecord(widget.record.id!);
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Close screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.textBlue,
            ),
            child: Text(
              'DELETE',
              style: GoogleFonts.inter(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        title: Text(
          'Edit Records',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'Date',
              controller: _dateController,
              isReadOnly: true,
              onTap: () => _selectDate(context),
              suffixIcon: const Icon(
                Icons.calendar_today,
                color: AppColors.primaryBlue,
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Steps Walk',
              controller: _stepsController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Calories Burned',
              controller: _caloriesController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Water Intake (ml)',
              controller: _waterController,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Note',
              controller: _noteController,
              maxLines: 3,
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'Cancel',
                    onPressed: () => Navigator.pop(context),
                    color: AppColors
                        .textBlue, // Using textBlue for cancel button as per design roughly (or lighter)
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomButton(
                    text: 'Save',
                    onPressed: _updateRecord,
                    color: AppColors.textBlue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: 'Delete Record',
              onPressed: _deleteRecord,
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}
