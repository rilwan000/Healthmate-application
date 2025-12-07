class UserProfile {
  final int? id;
  final String name;
  final int age;
  final String gender;
  final double height; // in cm
  final double weight; // in kg
  final double? targetWeight; // in kg
  final String activityLevel;

  UserProfile({
    this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.height,
    required this.weight,
    this.targetWeight,
    required this.activityLevel,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
      'height': height,
      'weight': weight,
      'target_weight': targetWeight,
      'activity_level': activityLevel,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'] as int?,
      name: map['name'] as String,
      age: map['age'] as int,
      gender: map['gender'] as String,
      height: (map['height'] as num).toDouble(),
      weight: (map['weight'] as num).toDouble(),
      targetWeight: map['target_weight'] != null
          ? (map['target_weight'] as num).toDouble()
          : null,
      activityLevel: map['activity_level'] as String,
    );
  }
}
