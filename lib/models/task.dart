class Task {
  final int? id;
  final String title;
  final bool isDone;

  Task({
    this.id,
    required this.title,
    this.isDone = false,
  });

  Task copyWith({
    int? id,
    String? title,
    bool? isDone,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
    );
  }
}