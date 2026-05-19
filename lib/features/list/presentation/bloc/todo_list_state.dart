import 'package:equatable/equatable.dart';

import '../../domain/entities/todo_list_entity.dart';

abstract class TodoListState extends Equatable {

  const TodoListState();

  @override
  List<Object?> get props => [];

}

class TodoListInitial extends TodoListState {}

class TodoListLoading extends TodoListState {}

class TodoListLoaded extends TodoListState {

  final List<TodoListEntity> lists;

  const TodoListLoaded(this.lists);

  @override
  List<Object?> get props => [lists];

}

class TodoListError extends TodoListState {

  final String message;

  const TodoListError(this.message);

  @override
  List<Object?> get props => [message];

}