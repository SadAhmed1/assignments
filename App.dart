
import 'package:flutter/material.dart';
import 'package:skills_development/Course%20card.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Courses',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
     body: Column(
       children: [
         CourseCard(imageUrl: "imageUrl", title: "title", tags: ["tags"])
       ],
     ),
    );
  }
}
