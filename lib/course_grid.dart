import 'package:flutter/material.dart';

import 'course_item.dart';

class CourseGrid extends StatelessWidget {
  final List<Map<String, dynamic>> courses = [
    {
      "title": "Flutter App development",
      "image": "assets/app.jpg",
      "batch": {
        "icon": Icons.school,
        "text": "ব্যাচ ৬"
      },
      "duration": {
        "icon": Icons.calendar_today,
        "text": "৬ মাস ব্যাপী"
      },
      "days": {
        "icon": Icons.access_time,
        "text": "৬ দিন ব্যাপী"
      },
    },
    {
      "title": "Web Development",
      "image": "assets/web.jpg",
      "batch": {
        "icon": Icons.school,
        "text": "ব্যাচ ৫"
      },
      "duration": {
        "icon": Icons.calendar_today,
        "text": "৬ মাস ব্যাপী"
      },
      "days": {
        "icon": Icons.access_time,
        "text": "৬ দিন ব্যাপী"
      },
    },
    {
      "title": "ASP.Net Core Development",
      "image": "assets/asp.jpg",
      "batch": {
        "icon": Icons.school,
        "text": "ব্যাচ ৪"
      },
      "duration": {
        "icon": Icons.calendar_today,
        "text": "৬ মাস ব্যাপী"
      },
      "days": {
        "icon": Icons.access_time,
        "text": "৬ দিন ব্যাপী"
      },
    },
    {
      "title": "SQA: Manual & Automated",
      "image": "assets/sqa.jpg",
      "batch": {
        "icon": Icons.school,
        "text": "ব্যাচ ৩"
      },
      "duration": {
        "icon": Icons.calendar_today,
        "text": "৩ মাস ব্যাপী"
      },
      "days": {
        "icon": Icons.access_time,
        "text": "৪ দিন ব্যাপী"
      },
    },
  ];

   CourseGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Courses"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 cards per row
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.72,
          ),
          itemCount: courses.length,
          itemBuilder: (context, index) {
            final course = courses[index];
            return CourseItem(
              title: course["title"],
              image: course["image"],
              batch: course["batch"],
              duration: course["duration"],
              days: course["days"],
            );
          },
        ),
      ),
    );
  }
}