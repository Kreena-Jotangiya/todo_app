import '../../domain/entities/todo_list_entity.dart';

class TodoListModel extends TodoListEntity {

  const TodoListModel({
    required super.id,
    required super.title,
    required super.createdAt,
    required super.userId,
  });

  factory TodoListModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return TodoListModel(
      id: json['id'],
      title: json['title'],
      createdAt: DateTime.parse(json['createdAt']),
        userId: json['userId'],
    );

  }

  Map<String, dynamic> toJson() {

    return {
      'id': id,
      'title': title,
      'createdAt': createdAt.toIso8601String(),
      'userId': userId,
    };

  }

}