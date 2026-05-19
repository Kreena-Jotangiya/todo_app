import 'package:equatable/equatable.dart';

import '../../domain/entities/task_entity.dart';

abstract class TaskEvent extends Equatable {

  const TaskEvent();

  @override
  List<Object?> get props => [];

}

class AddTaskEvent extends TaskEvent {

  final TaskEntity task;

  const AddTaskEvent(this.task);

  @override
  List<Object?> get props => [task];

}

class GetTasksEvent extends TaskEvent {

  final String listId;

  const GetTasksEvent(this.listId);

  @override
  List<Object?> get props => [listId];

}

class UpdateTaskEvent extends TaskEvent {

  final TaskEntity task;

  const UpdateTaskEvent(this.task);

  @override
  List<Object?> get props => [task];

}

class DeleteTaskEvent extends TaskEvent {

  final String taskId;
  final String listId;

  const DeleteTaskEvent({
    required this.taskId,
    required this.listId,
  });

  @override
  List<Object?> get props => [
    taskId,
    listId,
  ];

}