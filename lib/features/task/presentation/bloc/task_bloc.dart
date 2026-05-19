import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/delete_task_usecase.dart';
import '../../data/datasource/task_remote_datasource.dart';
import '../../data/repository/task_repository_impl.dart';
import '../../domain/usecases/update_task_usecase.dart';
import '../../domain/usecases/add_task_usecase.dart';
import '../../domain/usecases/get_task_usecase.dart';

import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {

  late AddTaskUseCase addTaskUseCase;
  late GetTasksUseCase getTasksUseCase;
  late UpdateTaskUseCase updateTaskUseCase;
  late DeleteTaskUseCase deleteTaskUseCase;

  TaskBloc() : super(TaskInitial()) {

    final repository = TaskRepositoryImpl(

      remoteDataSource: TaskRemoteDataSource(
        firestore: FirebaseFirestore.instance,
      ),

    );

    addTaskUseCase =
        AddTaskUseCase(repository);

    getTasksUseCase =
        GetTasksUseCase(repository);

    updateTaskUseCase =
        UpdateTaskUseCase(repository);

    deleteTaskUseCase =
        DeleteTaskUseCase(repository);

    on<AddTaskEvent>(_onAddTask);
    on<GetTasksEvent>(_onGetTasks);
    on<UpdateTaskEvent>(_onUpdateTask);
    on<DeleteTaskEvent>(_onDeleteTask);  }

  Future<void> _onAddTask(

      AddTaskEvent event,
      Emitter<TaskState> emit,

      ) async {

    try {

      await addTaskUseCase(
        event.task,
      );

      final tasks = await getTasksUseCase(
        event.task.listId,
      );

      emit(
        TaskLoaded(tasks),
      );

    } catch (e) {

      emit(

        TaskError(
          e.toString(),
        ),

      );

    }

  }

  Future<void> _onGetTasks(

      GetTasksEvent event,
      Emitter<TaskState> emit,

      ) async {

    emit(TaskLoading());

    try {

      final tasks =
      await getTasksUseCase(
        event.listId,
      );

      emit(
        TaskLoaded(tasks),
      );

    } catch (e) {

      emit(

        TaskError(
          e.toString(),
        ),

      );

    }

  }

  Future<void> _onUpdateTask(

      UpdateTaskEvent event,
      Emitter<TaskState> emit,

      ) async {

    try {

      await updateTaskUseCase(
        event.task,
      );

      final tasks =
      await getTasksUseCase(
        event.task.listId,
      );

      emit(
        TaskLoaded(tasks),
      );

    } catch (e) {

      emit(

        TaskError(
          e.toString(),
        ),

      );

    }

  }

  Future<void> _onDeleteTask(

      DeleteTaskEvent event,
      Emitter<TaskState> emit,

      ) async {
    try {
      await deleteTaskUseCase(
        event.taskId,
      );
      final tasks =
      await getTasksUseCase(
        event.listId,
      );
      emit(
        TaskLoaded(tasks),
      );
    } catch (e) {
      emit(
        TaskError(
          e.toString(),
        ),
      );
    }
  }
}