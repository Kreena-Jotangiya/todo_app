import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasource/task_remote_datasource.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<void> addTask(
      TaskEntity task,
      ) async {

    final taskModel = TaskModel(

      id: task.id,
      title: task.title,
      description: task.description,
      isCompleted: task.isCompleted,
      createdAt: task.createdAt,
      listId: task.listId,
      userId: task.userId,
      priority: task.priority,
      progress: task.progress,
    );

    await remoteDataSource.addTask(
      taskModel,
    );
  }

  @override
  Future<List<TaskEntity>>
  getTasks(
      String listId,
      ) async {

    return await remoteDataSource.getTasks(
      listId,
    );
  }

  @override
  Future<void> updateTask(
      TaskEntity task,
      ) async {

    final taskModel = TaskModel(

      id: task.id,
      title: task.title,
      description: task.description,
      isCompleted: task.isCompleted,
      createdAt: task.createdAt,
      listId: task.listId,
      userId: task.userId,
      priority: task.priority,
      progress: task.progress,
    );

    await remoteDataSource.updateTask(
      taskModel,
    );
  }

  @override
  Future<void> deleteTask(
      String taskId,
      ) async {

    await remoteDataSource.deleteTask(
      taskId,
    );
  }
}