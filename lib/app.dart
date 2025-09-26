
import 'package:flutter/material.dart';
import 'package:module_13_assignment/course_grid.dart';
import 'package:module_13_assignment/grid_basic.dart';
import 'package:module_13_assignment/grid_view_builder.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Grid Page Design',
      theme: ThemeData(

      ),
      //home: GridViewBasic(),
      // home: GridViewBuilder(),
      home: CourseGrid(),
    );
  }
}