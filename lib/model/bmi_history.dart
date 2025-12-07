class BMIHistory {
  final int? id;
  final String date;
  final double bmi;
  final double weight;

  BMIHistory({
    this.id,
    required this.date,
    required this.bmi,
    required this.weight,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'date': date, 'bmi': bmi, 'weight': weight};
  }

  factory BMIHistory.fromMap(Map<String, dynamic> map) {
    return BMIHistory(
      id: map['id'] as int?,
      date: map['date'] as String,
      bmi: (map['bmi'] as num).toDouble(),
      weight: (map['weight'] as num).toDouble(),
    );
  }
}
