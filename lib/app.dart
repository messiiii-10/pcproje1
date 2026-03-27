import 'package:flutter/material.dart';

import 'controllers/counter_controller.dart';
import 'views/home_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.controller});

  final CounterController controller;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter MVC',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: HomeView(controller: controller),
    );
  }
}
