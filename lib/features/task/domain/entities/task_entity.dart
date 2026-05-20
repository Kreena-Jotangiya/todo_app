import 'package:equatable/equatable.dart';

class TaskEntity extends Equatable {

  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final String listId;
  final String userId;
  final String priority;
  final double progress;


  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
    required this.listId,
    required this.userId,
    required this.priority,
    required this.progress,

  });

  @override
  List<Object?> get props => [

    id,
    title,
    description,
    isCompleted,
    createdAt,
    listId,
    userId,
  ];

}