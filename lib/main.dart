// import 'package:flutter/material.dart';
// import 'package:skills_development/App.dart';
// import 'package:skills_development/Course%20card.dart';
//
// main(){
//   runApp(const MyApp());
// }
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title:"Module 13 Assignment",
//       home:CourseCard(imageUrl: 'https://cdn.ostad.app/course/cover/2024-12-17T11-35-19.890Z-Course%20Thumbnail%2012.jpg',
//           tags: ["ব্যাচ 19", "৮০ ক্লাস", "৬ মাস", "সন্ধ্যা"], title: 'Full Stack Web Development with JavaScript (MERN)'),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'Course card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // sample courses list
    final courses = [
      {
        "title": "Full Stack Web Development with JavaScript (MERN)",
        "image":
            "https://cdn.ostad.app/course/cover/2024-12-17T11-35-19.890Z-Course%20Thumbnail%2012.jpg",
        "tags": ["ব্যাচ 19", "৮০ ক্লাস", "৬ মাস", "সন্ধ্যা"],
      },
      {
        "title": "Full Stack Web Development with Python, Django & React",
        "image":
            "https://cdn.ostad.app/course/cover/2024-12-19T15-48-52.487Z-Full-Stack-Web-Development-with-Python,-Django-&-React.jpg",
        "tags": ["ব্যাচ 20", "৭৫ ক্লাস", "৬ মাস", "রাত"],
      },
      {
        "title": "Full Stack Web Development with ASP.Net Core",
        "image":
            "https://cdn.ostad.app/course/cover/2024-12-18T15-29-34.261Z-Untitled-1%20(23).jpg",
        "tags": ["ব্যাচ 21", "৭০ ক্লাস", "৬ মাস", "সকাল"],
      },
      {
        "title": "SQA: Manual & Automated Testing",
        "image":
            "https://cdn.ostad.app/course/cover/2024-12-18T15-24-44.114Z-Untitled-1%20(21).jpg",
        "tags": ["ব্যাচ 22", "৬৫ ক্লাস", "৪ মাস", "রাত"],
      },
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Module 13 Assignment",
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Courses",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),centerTitle: true,
          backgroundColor: Colors.blue,foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            itemCount: courses.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // প্রতি row-এ ২টি কার্ড
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              final course = courses[index];
              return CourseCard(
                imageUrl: course["image"] as String,
                tags: List<String>.from(course["tags"] as List),
                title: course["title"] as String,
              );
            },
          ),
        ),
      ),
    );
  }
}
