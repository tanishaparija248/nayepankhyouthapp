import 'package:flutter/material.dart';

class OpportunitiesScreen extends StatelessWidget {
  const OpportunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final opportunities = [
      {
        "title": "Campus Ambassador",
        "description":
        "Represent NayePankh in your college and organize activities."
      },
      {
        "title": "Content Writing Intern",
        "description":
        "Create blogs, social media posts and awareness content."
      },
      {
        "title": "Event Coordinator",
        "description":
        "Help manage workshops and community events."
      },
      {
        "title": "Social Media Volunteer",
        "description":
        "Spread awareness through digital campaigns."
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5EFE6),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Opportunities",
          style: TextStyle(
            color: Color(0xFF3A3A3A),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF3A3A3A)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: opportunities.length,
        itemBuilder: (context, index) {
          final item = opportunities[index];

          return Card(
            color: Colors.white,
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.work,
                color: Color(0xFF4F6F52),
              ),
              title: Text(
                item["title"]!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3A3A3A),
                ),
              ),
              subtitle: Text(
                item["description"]!,
                style: const TextStyle(color: Color(0xFF6B6B6B)),
              ),
            ),
          );
        },
      ),
    );
  }
}
