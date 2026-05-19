import 'package:equatable/equatable.dart';

import '../../domain/entities/todo_list_entity.dart';

abstract class TodoListEvent extends Equatable {

  const TodoListEvent();

  @override
  List<Object?> get props => [];

}

class CreateListEvent extends TodoListEvent {

  final TodoListEntity todoList;

  const CreateListEvent(this.todoList);

  @override
  List<Object?> get props => [todoList];

}

class GetListsEvent extends TodoListEvent {}

class DeleteListEvent extends TodoListEvent {

  final String id;

  const DeleteListEvent(this.id);

  @override
  List<Object?> get props => [id];

}

class RenameListEvent extends TodoListEvent {

  final TodoListEntity todoList;

  const RenameListEvent(this.todoList);

  @override
  List<Object?> get props => [todoList];

}