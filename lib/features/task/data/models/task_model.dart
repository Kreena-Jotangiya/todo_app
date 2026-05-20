import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/task_entity.dart';

class TaskModel extends TaskEntity {

  const TaskModel({
    required super.id,
    required super.title,
    required super.description,
    required super.isCompleted,
    required super.createdAt,
    required super.listId,
    required super.userId,
    required super.priority,
    required super.progress,
  });

  factory TaskModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return TaskModel(

      id: json['id'],
      title: json['title'],
      description: json['description'],
      isCompleted: json['isCompleted'],
      createdAt: (json['createdAt'] as Timestamp).toDate(),
      listId: json['listId'],
      userId: json['userId'],
      priority: json['priority'] ?? "Medium",
      progress: (json['progress'] ?? 0).toDouble(),

    );

  }

  Map<String, dynamic> toJson() {

    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'createdAt': createdAt,
      'listId': listId,
      'userId': userId,
      'priority': priority,
      'progress': progress,
    };
  }
}