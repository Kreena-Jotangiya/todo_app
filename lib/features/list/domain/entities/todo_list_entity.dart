import 'package:equatable/equatable.dart';

class TodoListEntity extends Equatable {

  final String id;
  final String title;
  final DateTime createdAt;
  final String userId;
  final int totalTasks;
  final int completedTasks;

  TodoListEntity({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.userId,
    this.totalTasks = 0,
    this.completedTasks = 0,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    createdAt,
    userId,
  ];
}