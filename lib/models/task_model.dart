class Task {
  final String id;
  final String title;
  bool isComleted;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    this.isComleted = false,
    required this.createdAt,
  });
}
