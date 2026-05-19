import 'package:equatable/equatable.dart';

class TodoListEntity extends Equatable {

  final String id;
  final String title;
  final DateTime createdAt;
  final String userId;

  const TodoListEntity({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.userId,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    createdAt,
    userId,
  ];

}