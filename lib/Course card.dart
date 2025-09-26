import 'package:flutter/material.dart';

// ================= CourseCard =================
class CourseCard extends StatelessWidget {
  final String imageUrl; // কোর্সের ছবি
  final String title; // কোর্সের নাম
  final List<String> tags; // কোর্সের ট্যাগ/বিবরণ

  const CourseCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.tags,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= Image =================
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.network(
                imageUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            // ================= Title =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Wrap(
                spacing: 6,
                children: tags.map((tag) {
                  return Chip(
                    label: Text(tag, style: const TextStyle(fontSize: 10)),
                    padding: EdgeInsets.zero,
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // ================= Tags Row =================

            // const Spacer(),

            // ================= Button =================
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 35),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                child: const Text("বিস্তারিত দেখুন →"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= CourseGridPage =================
class CourseGridPage extends StatelessWidget {
  const CourseGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ================= Courses List =================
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

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // প্রতি row-এ ২টি কার্ড
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.75, // কার্ডের উচ্চতা-প্রস্থ অনুপাত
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
    );
  }
}
