import 'package:flutter/material.dart';

class CertificatesScreen extends StatelessWidget {
  const CertificatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5EFE6),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Certificates",
          style: TextStyle(
            color: Color(0xFF3A3A3A),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF3A3A3A)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _certificateItem("Education Drive Certificate", "Participation Certificate"),
          const SizedBox(height: 12),
          _certificateItem("Volunteer Certificate", "Community Service"),
          const SizedBox(height: 12),
          _certificateItem("Workshop Certificate", "Skill Development"),
        ],
      ),
    );
  }

  Widget _certificateItem(String title, String subtitle) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: const Icon(
          Icons.workspace_premium,
          color: Color(0xFF4F6F52),
          size: 30,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF3A3A3A),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Color(0xFF6B6B6B)),
        ),
        trailing: const Icon(Icons.download, color: Color(0xFF4F6F52)),
      ),
    );
  }
}
