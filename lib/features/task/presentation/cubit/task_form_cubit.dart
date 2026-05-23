import 'package:flutter_bloc/flutter_bloc.dart';

class TaskFormState {

  final String priority;
  final double progress;

  const TaskFormState({
    required this.priority,
    required this.progress,
  });

  TaskFormState copyWith({
    String? priority,
    double? progress,
  }) {
    return TaskFormState(
      priority: priority ?? this.priority,
      progress: progress ?? this.progress,
    );
  }
}

class TaskFormCubit extends Cubit<TaskFormState> {

  TaskFormCubit()
      : super(
    const TaskFormState(
      priority: "Low",
      progress: 0,
    ),
  );

  void changePriority(String priority) {

    emit(
      state.copyWith(
        priority: priority,
      ),
    );
  }

  void changeProgress(double progress) {

    emit(
      state.copyWith(
        progress: progress,
      ),
    );
  }

  void setInitialValues({
    required String priority,
    required double progress,
  }) {

    emit(
      TaskFormState(
        priority: priority,
        progress: progress,
      ),
    );
  }

  void reset() {

    emit(
      const TaskFormState(
        priority: "Low",
        progress: 0,
      ),
    );
  }
}