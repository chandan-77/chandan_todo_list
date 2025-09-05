class TodoModel {
  String title;
  bool isDone;

  TodoModel({required this.title, this.isDone = false});

  Map<String, dynamic> toMap() => {'title': title, 'isDone': isDone};

  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(title: map['title'], isDone: map['isDone']);
  }
}
