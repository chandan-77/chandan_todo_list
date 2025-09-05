import 'package:chandan_assignement_app/pages/splashscreen.dart';
import 'package:chandan_assignement_app/todo_provider/todo_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  // adding the todo provide by which it will be aviable throughout the app
  runApp(
    ChangeNotifierProvider(create: (_) => TodoProvider(), 
    child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do App',
      debugShowCheckedModeBanner: false, // make sure to remove the debug symbol
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: SplashScreen(), //splashscreen route
    );
  }
}
