class Task {
  final int? id;
  final String title;
  final bool isDone;
  final String updatedAt;
  final bool isSynced;

  Task({
    this.id,
    required this.title,
    this.isDone = false,
    String? updatedAt,
    this.isSynced = false,
  }) : updatedAt = updatedAt ?? DateTime.now().toIso8601String();

  Task copyWith({
    int? id,
    String? title,
    bool? isDone,
    String? updatedAt,
    bool? isSynced,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      updatedAt: updatedAt ?? this.updatedAt,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'is_done': isDone ? 1 : 0,
      'updated_at': updatedAt,
      'is_synced': isSynced ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as int?,
      title: map['title'] as String,
      isDone: (map['is_done'] as int) == 1,
      updatedAt: map['updated_at'] as String,
      isSynced: (map['is_synced'] as int) == 1,
    );
  }
}