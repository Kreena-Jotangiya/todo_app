import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart'
as backgroundColor;

import '../../../../core/widgets/common_widgets.dart';

import '../../../list/domain/entities/todo_list_entity.dart';
import '../../../list/presentation/bloc/todo_list_bloc.dart';
import '../../../list/presentation/bloc/todo_list_event.dart';
import '../../../list/presentation/bloc/todo_list_state.dart';

import '../../../profile/presentation/pages/profile_screen.dart';
import '../../../task/presentation/pages/task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final listController =
  TextEditingController();

  final FocusNode listFocusNode =
  FocusNode();

  @override
  void initState() {
    super.initState();

    context
        .read<TodoListBloc>()
        .add(
      GetListsEvent(),
    );
  }

  @override
  void dispose() {
    listController.dispose();
    listFocusNode.dispose();
    super.dispose();
  }

  void showAddListDialog() {

    listController.clear();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,

      builder: (_) {

        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context)
                .viewInsets
                .bottom,
          ),

          child: Container(
            padding: const EdgeInsets.all(24),

            decoration: const BoxDecoration(
              color: Colors.white,

              borderRadius:
              BorderRadius.vertical(
                top: Radius.circular(30),
              ),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [

                Container(
                  width: 50,
                  height: 5,

                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,

                    borderRadius:
                    BorderRadius.circular(
                      20,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "Create New List",

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: listController,
                  focusNode: listFocusNode,
                  hintText:
                  "Enter list name",
                ),

                const SizedBox(height: 25),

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

                    onPressed: createList,

                    child: const Text(
                      "Create",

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
        );
      },
    );
  }

  void createList() {

    if (listController.text
        .trim()
        .isEmpty) {

      CustomSnackbar.show(
        context,
        "List name required",
      );

      return;
    }

    final todoList = TodoListEntity(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .toString(),

      title:
      listController.text.trim(),

      createdAt: DateTime.now(),

      userId: FirebaseAuth
          .instance
          .currentUser!
          .uid,
    );

    context
        .read<TodoListBloc>()
        .add(
      CreateListEvent(
        todoList,
      ),
    );

    listController.clear();

    Navigator.pop(context);
  }

  @override
  Widget build(
      BuildContext context,
      ) {

    return Scaffold(
      backgroundColor:
      backgroundColor
          .AppColors
          .background,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,

        backgroundColor:
        backgroundColor
            .AppColors
            .background,

        elevation: 0,

        title: const Text(
          "My Todo",

          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        actions: [

          Padding(
            padding:
            const EdgeInsets.only(
              right: 16,
            ),

            child: GestureDetector(
              onTap: () {

                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (_) =>
                    const ProfileScreen(),
                  ),
                );
              },

              child: Container(
                padding:
                const EdgeInsets.all(2),

                decoration:
                const BoxDecoration(
                  shape: BoxShape.circle,

                  gradient:
                  LinearGradient(
                    colors: [

                      backgroundColor
                          .AppColors
                          .primary,

                      backgroundColor
                          .AppColors
                          .secondaryButton,
                    ],
                  ),
                ),

                child: const CircleAvatar(
                  radius: 22,

                  backgroundColor:
                  Colors.white,

                  child: Icon(
                    Icons.person,

                    color:
                    backgroundColor
                        .AppColors
                        .primaryButton,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      floatingActionButton:
      FloatingActionButton.extended(

        backgroundColor:
        backgroundColor
            .AppColors
            .primaryButton,

        onPressed:
        showAddListDialog,

        icon: const Icon(
          Icons.add,
          color: Colors.white,
        ),

        label: const Text(
          "New List",

          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(20),

        child: BlocBuilder<
            TodoListBloc,
            TodoListState>(

          builder:
              (context, state) {

            if (state
            is TodoListLoading) {

              return const CustomLoader();
            }

            if (state
            is TodoListLoaded) {

              final shuffledLists =
              List<TodoListEntity>.from(
                state.lists,
              )..shuffle();

              if (shuffledLists
                  .isEmpty) {

                return Column(
                  mainAxisAlignment:
                  MainAxisAlignment
                      .center,

                  children: [

                    Icon(
                      Icons
                          .note_alt_outlined,

                      size: 100,

                      color: Colors
                          .grey
                          .shade400,
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    const Text(
                      "No Todo Lists Yet",

                      style: TextStyle(
                        fontSize: 24,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Create your first todo list",

                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                );
              }

              return ListView.builder(

                itemCount:
                shuffledLists.length,

                itemBuilder:
                    (context, index) {

                  final todoList =
                  shuffledLists[index];

                  final progress =
                  todoList.totalTasks == 0
                      ? 0.0
                      : todoList
                      .completedTasks /
                      todoList
                          .totalTasks;

                  return Container(

                    margin:
                    const EdgeInsets.only(
                      bottom: 18,
                    ),

                    decoration:
                    BoxDecoration(
                      color:
                      Colors.pink.shade50,

                      borderRadius:
                      BorderRadius.circular(
                        24,
                      ),
                    ),

                    child: ListTile(

                      contentPadding:
                      const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),

                      leading: Container(

                        padding:
                        const EdgeInsets.all(
                          12,
                        ),

                        decoration:
                        BoxDecoration(

                          gradient:
                          const LinearGradient(
                            colors: [

                              backgroundColor
                                  .AppColors
                                  .primary,

                              backgroundColor
                                  .AppColors
                                  .primaryButton,
                            ],
                          ),

                          borderRadius:
                          BorderRadius.circular(
                            16,
                          ),
                        ),

                        child: const Icon(
                          Icons.list_alt,
                          color: Colors.white,
                        ),
                      ),

                      trailing:
                      PopupMenuButton(
                        itemBuilder:
                            (context) => [
                          const PopupMenuItem(
                            value: "delete",
                            child: Text("Delete List",
                            ),
                          ),
                        ],

                        onSelected: (value) {
                          if (value == "delete") {
                            context
                                .read<TodoListBloc>()
                                .add(
                              DeleteListEvent(
                                todoList.id,
                              ),
                            );
                          }
                        },
                      ),

                      title: Text(
                        todoList.title,

                        style:
                        const TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      subtitle: Padding(
                        padding:
                        const EdgeInsets.only(
                          top: 8,
                        ),

                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                          children: [

                            LinearProgressIndicator(
                              value: progress,
                              minHeight: 8,
                              borderRadius:
                              BorderRadius.circular(20),

                              backgroundColor: Colors
                                  .grey
                                  .shade300,

                              color: backgroundColor
                                  .AppColors
                                  .primaryButton,
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "${todoList.completedTasks} of ${todoList.totalTasks} tasks completed",

                              style:
                              const TextStyle(
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),

                      onTap: () async {

                        await Navigator.push(
                          context,

                          MaterialPageRoute(
                            builder: (_) =>
                                TaskScreen(
                                  todoList:
                                  todoList,
                                ),
                          ),
                        );

                        context
                            .read<TodoListBloc>()
                            .add(
                          GetListsEvent(),
                        );
                      },
                    ),
                  );
                },
              );
            }

            if (state
            is TodoListError) {

              return Center(
                child: Text(
                  state.message,
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}