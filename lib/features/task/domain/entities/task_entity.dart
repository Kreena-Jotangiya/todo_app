import 'package:equatable/equatable.dart';

class TaskEntity extends Equatable {

  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime createdAt;
  final String listId;
  final String userId;

  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
    required this.listId,
    required this.userId,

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