class Task {
  int? id;
  String title;
  bool completed;

  Task({this.id, required this.title, this.completed = false});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'completed': completed ? 1 : 0,
    };
  }
}