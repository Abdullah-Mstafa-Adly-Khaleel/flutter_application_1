import 'package:flutter/material.dart';
import 'screens/tasks_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Tasks App',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xfff6f9fc),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff3b59c9)),
        useMaterial3: true,
      ),
      home: const TasksScreen(),
    );
  }
}
