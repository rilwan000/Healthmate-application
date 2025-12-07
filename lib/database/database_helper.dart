import 'package:health_mate/model/health_record.dart';
import 'package:health_mate/model/user_profile.dart';
import 'package:health_mate/model/bmi_history.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('health_mate_v2.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
    );
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
      const textType = 'TEXT NOT NULL';
      const integerType = 'INTEGER NOT NULL';
      const realType = 'REAL NOT NULL';
      const realTypeNullable = 'REAL';

      await db.execute('''
      CREATE TABLE user_profile ( 
        id $idType, 
        name $textType,
        age $integerType,
        gender $textType,
        height $realType,
        weight $realType,
        target_weight $realTypeNullable,
        activity_level $textType
      )
      ''');

      await db.execute('''
      CREATE TABLE bmi_history ( 
        id $idType, 
        date $textType,
        bmi $realType,
        weight $realType
      )
      ''');
    }
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const integerType = 'INTEGER NOT NULL';
    const textTypeNullable = 'TEXT';
    const realTypeNullable = 'REAL';
    const realType = 'REAL NOT NULL';

    await db.execute('''
CREATE TABLE records ( 
  id $idType, 
  date $textType,
  steps $integerType,
  calories $integerType,
  water_intake $integerType,
  type $textTypeNullable,
  amount $realTypeNullable,
  note $textTypeNullable
  )
''');

    await db.execute('''
CREATE TABLE user_profile ( 
  id $idType, 
  name $textType,
  age $integerType,
  gender $textType,
  height $realType,
  weight $realType,
  target_weight $realTypeNullable,
  activity_level $textType
  )
''');

    await db.execute('''
CREATE TABLE bmi_history ( 
  id $idType, 
  date $textType,
  bmi $realType,
  weight $realType
  )
''');
  }

  Future<HealthRecord> create(HealthRecord record) async {
    final db = await instance.database;
    final id = await db.insert('records', record.toMap());
    return HealthRecord(
      id: id,
      date: record.date,
      steps: record.steps,
      calories: record.calories,
      waterIntake: record.waterIntake,
      type: record.type,
      amount: record.amount,
      note: record.note,
    );
  }

  Future<HealthRecord> readRecord(int id) async {
    final db = await instance.database;

    final maps = await db.query(
      'records',
      columns: [
        'id',
        'date',
        'steps',
        'calories',
        'water_intake',
        'type',
        'amount',
        'note',
      ],
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return HealthRecord.fromMap(maps.first);
    } else {
      throw Exception('ID $id not found');
    }
  }

  Future<List<HealthRecord>> readAllRecords() async {
    final db = await instance.database;
    final orderBy = 'date DESC';
    final result = await db.query('records', orderBy: orderBy);

    return result.map((json) => HealthRecord.fromMap(json)).toList();
  }

  Future<int> update(HealthRecord record) async {
    final db = await instance.database;

    return db.update(
      'records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await instance.database;

    return await db.delete('records', where: 'id = ?', whereArgs: [id]);
  }

  // User Profile Methods
  Future<UserProfile> createUserProfile(UserProfile userProfile) async {
    final db = await instance.database;
    final id = await db.insert('user_profile', userProfile.toMap());
    return UserProfile(
      id: id,
      name: userProfile.name,
      age: userProfile.age,
      gender: userProfile.gender,
      height: userProfile.height,
      weight: userProfile.weight,
      targetWeight: userProfile.targetWeight,
      activityLevel: userProfile.activityLevel,
    );
  }

  Future<UserProfile?> getUserProfile() async {
    final db = await instance.database;
    final maps = await db.query('user_profile');

    if (maps.isNotEmpty) {
      return UserProfile.fromMap(maps.first);
    } else {
      return null;
    }
  }

  Future<int> updateUserProfile(UserProfile userProfile) async {
    final db = await instance.database;
    return db.update(
      'user_profile',
      userProfile.toMap(),
      where: 'id = ?',
      whereArgs: [userProfile.id],
    );
  }

  // BMI History Methods
  Future<BMIHistory> createBMIHistory(BMIHistory bmiHistory) async {
    final db = await instance.database;
    final id = await db.insert('bmi_history', bmiHistory.toMap());
    return BMIHistory(
      id: id,
      date: bmiHistory.date,
      bmi: bmiHistory.bmi,
      weight: bmiHistory.weight,
    );
  }

  Future<List<BMIHistory>> readAllBMIHistory() async {
    final db = await instance.database;
    final orderBy = 'date DESC';
    final result = await db.query('bmi_history', orderBy: orderBy);

    return result.map((json) => BMIHistory.fromMap(json)).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
