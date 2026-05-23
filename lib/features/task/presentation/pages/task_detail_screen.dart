import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart'
as backgroundColor;

import '../../domain/entities/task_entity.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';

class TaskDetailScreen extends StatefulWidget {
  final TaskEntity task;
  const TaskDetailScreen({
    super.key,
    required this.task,
  });

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late TextEditingController notesController;

  @override
  void initState() {
    super.initState();

    notesController = TextEditingController(
          text:
          widget.task.description,
        );
  }

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: backgroundColor
          .AppColors
          .background,

      appBar: AppBar(
        backgroundColor: backgroundColor
            .AppColors
            .background,

        elevation: 0,
        title: const Text("Task Details",
          style: TextStyle(
            color: Colors.black,
          ),
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.pink.shade50,
              borderRadius: BorderRadius.circular(24),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.task.title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),
                Row(
                  children: [
                    const Text("Priority : ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      widget.task.priority,
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text("Status : ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      widget.task
                          .isCompleted
                          ? "Completed"
                          : "Pending",
                    ),
                  ],
                ),

                const SizedBox(height: 25),
                const Text("Notes",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  maxLines: 10,
                  decoration: InputDecoration(
                    hintText: "Write your notes here...",
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: backgroundColor
                          .AppColors
                          .primaryButton,

                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                      ),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),

                    onPressed: () {
                      final updatedTask =
                      TaskEntity(
                        id: widget.task.id,
                        title: widget.task.title,
                        description: notesController.text,
                        isCompleted: widget.task.isCompleted,
                        createdAt: widget.task.createdAt,
                        listId: widget.task.listId,
                        userId: widget.task.userId,
                        priority: widget.task.priority,
                        progress: widget.task.progress,
                      );

                      context
                          .read<TaskBloc>()
                          .add(
                        UpdateTaskEvent(
                          updatedTask,
                        ),
                      );
                      Navigator.pop(context);
                    },

                    child: const Text(
                      "Save Notes",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}