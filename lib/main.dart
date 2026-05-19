import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:todo_app/features/auth/presentation/pages/splash_screen.dart';
import 'package:todo_app/features/auth/presentation/pages/welcome_screen.dart';
import 'firebase_options.dart';
//for offline data sync with firestore
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/auth/presentation/bloc/auth_block.dart';
import 'features/task/presentation/bloc/task_bloc.dart';
import 'features/list/presentation/bloc/todo_list_bloc.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseFirestore.instance.settings =
    const Settings(
      persistenceEnabled: true,
    );

  runApp(
      MultiBlocProvider(

        providers: [
          BlocProvider(create: (_) => AuthBloc()),
          BlocProvider(create: (_) => TaskBloc()),
          BlocProvider(create: (_) => TodoListBloc()),
        ],

        child: const MyApp(),

      )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}