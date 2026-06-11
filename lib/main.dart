import 'package:flutter/material.dart';
import 'package:next_todo/Screens/loading_screen.dart';
import 'package:next_todo/Screens/location_screen.dart';
import 'package:next_todo/Screens/todo_screen.dart';
import 'package:next_todo/providers/task_provider.dart';
import 'package:provider/provider.dart';
import 'package:next_todo/Screens/demo.dart';

void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => TaskProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
      //  title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home:LoadingScreen(),
      ),
    );
  }
}




