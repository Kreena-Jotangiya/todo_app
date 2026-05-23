import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/constants/app_colors.dart'
as backgroundColor;

import '../../../../core/widgets/common_widgets.dart';
import '../../../list/domain/entities/todo_list_entity.dart';
import '../../domain/entities/task_entity.dart';

class TaskBottomSheet extends StatelessWidget {

  final TodoListEntity todoList;
  final TaskEntity? task;
  final Function(TaskEntity taskEntity)onSave;

  const TaskBottomSheet({
    super.key,
    required this.todoList,
    required this.onSave,
    this.task,
  });

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController(
      text: task?.title ?? "",
    );

    // final descriptionController = TextEditingController(
    //   text: task?.description ?? "",
    // );

    final priorityNotifier = ValueNotifier<String>(
      task?.priority ?? "Low",
    );

    final progressNotifier = ValueNotifier<double>(
      task?.progress ?? 0,
    );

    return Padding(
      padding: EdgeInsets.only(
        bottom:
        MediaQuery.of(context)
            .viewInsets
            .bottom,
      ),

      child: Container(
        padding:
        const EdgeInsets.all(24),

        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius:
          BorderRadius.vertical(
            top: Radius.circular(30),
          ),
        ),

        child: SingleChildScrollView(
          child: Column(
            mainAxisSize:
            MainAxisSize.min,

            children: [

              Container(
                width: 50,
                height: 5,

                decoration:
                BoxDecoration(
                  color:
                  Colors.grey.shade300,

                  borderRadius:
                  BorderRadius.circular(
                    20,
                  ),
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              Text(
                task == null
                    ? "Add New Task"
                    : "Edit Task",

                style:
                const TextStyle(
                  fontSize: 22,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              CustomTextField(
                controller:
                titleController,

                hintText:
                "Task Title",

                prefixIcon:
                Icons.task_alt,
              ),

              // const SizedBox(
              //   height: 16,
              // ),
              //
              // CustomTextField(
              //   controller:
              //   descriptionController,
              //
              //   hintText:
              //   "Task Description",
              //
              //   prefixIcon:
              //   Icons.notes,
              //
              //   maxLines: 4,
              // ),

              const SizedBox(
                height: 20,
              ),

              ValueListenableBuilder(
                valueListenable:
                priorityNotifier,

                builder:
                    (
                    context,
                    value,
                    child,
                    ) {

                  return DropdownButtonFormField<String>(

                    value: value,

                    decoration:
                    InputDecoration(
                      labelText:
                      "Priority",

                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(
                          16,
                        ),
                      ),
                    ),

                    items: [
                      "Low",
                      "Medium",
                      "High",
                    ]
                        .map(
                          (priority) =>
                          DropdownMenuItem(
                            value:
                            priority,

                            child:
                            Text(
                              priority,
                            ),
                          ),
                    )
                        .toList(),

                    onChanged:
                        (newValue) {

                      priorityNotifier
                          .value = newValue!;
                    },
                  );
                },
              ),

              const SizedBox(
                height: 20,
              ),

              ValueListenableBuilder(
                valueListenable:
                progressNotifier,

                builder:
                    (
                    context,
                    value,
                    child,
                    ) {

                  return Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                    children: [

                      Text(
                        "Progress : ${value.toInt()}%",
                      ),

                      Slider(
                        value: value,

                        min: 0,
                        max: 100,

                        divisions: 10,

                        activeColor:
                        backgroundColor
                            .AppColors
                            .primaryButton,

                        label:
                        "${value.toInt()}%",

                        onChanged:
                            (newValue) {

                          progressNotifier
                              .value = newValue;
                        },
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(
                height: 20,
              ),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    backgroundColor
                        .AppColors
                        .primaryButton,

                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 16,
                    ),

                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        18,
                      ),
                    ),
                  ),

                  onPressed: () {

                    if (titleController.text
                        .trim()
                        .isEmpty) {

                      CustomSnackbar.show(
                        context,
                        "Task title required",
                      );

                      return;
                    }

                    final taskEntity =
                    TaskEntity(

                      id:
                      task?.id ??
                          DateTime.now()
                              .millisecondsSinceEpoch
                              .toString(),

                      title:
                      titleController.text
                          .trim(),

                      description:
                      task?.description ?? "",

                      isCompleted:
                      task?.isCompleted ??
                          false,

                      createdAt:
                      task?.createdAt ??
                          DateTime.now(),

                      listId:
                      todoList.id,

                      userId:
                      FirebaseAuth.instance
                          .currentUser!
                          .uid,

                      priority:
                      priorityNotifier.value,

                      progress:
                      progressNotifier.value,
                    );

                    onSave(
                      taskEntity,
                    );

                    Navigator.pop(
                      context,
                    );
                  },

                  child: Text(
                    task == null
                        ? "Add Task"
                        : "Save Task",

                    style:
                    const TextStyle(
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
    );
  }
}