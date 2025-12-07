class HealthRecord {
  final int? id;
  final String date;
  final int steps;
  final int calories;
  final int waterIntake;
  final String? type;
  final double? amount;
  final String? note;

  HealthRecord({
    this.id,
    required this.date,
    required this.steps,
    required this.calories,
    required this.waterIntake,
    this.type,
    this.amount,
    this.note,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'steps': steps,
      'calories': calories,
      'water_intake': waterIntake,
      'type': type,
      'amount': amount,
      'note': note,
    };
  }

  factory HealthRecord.fromMap(Map<String, dynamic> map) {
    return HealthRecord(
      id: map['id'] as int?,
      date: map['date'] as String,
      steps: map['steps'] as int,
      calories: map['calories'] as int,
      waterIntake: map['water_intake'] as int,
      type: map['type'] as String?,
      amount: map['amount'] != null
          ? (map['amount'] is int
                ? (map['amount'] as int).toDouble()
                : map['amount'] as double?)
          : null,
      note: map['note'] as String?,
    );
  }
}
