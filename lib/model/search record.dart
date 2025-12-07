class SearchRecord {
  final int? id;
  final String title;
  final String content;
  final DateTime createdAt;

  SearchRecord({
    this.id,
    required this.title,
    required this.content,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory SearchRecord.fromMap(Map<String, dynamic> m) => SearchRecord(
    id: m['id'] as int?,
    title: m['title'] as String,
    content: m['content'] as String,
    createdAt: DateTime.parse(m['created_at'] as String),
  );
}
