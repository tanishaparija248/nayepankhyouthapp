import 'package:flutter/material.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5EFE6),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Upcoming Events",
          style: TextStyle(
            color: Color(0xFF3A3A3A),
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFF3A3A3A)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [

          EventCard(
            title: "Education Support Drive",
            date: "15 July 2026",
            location: "Kanpur",
            description:
            "Volunteer-led teaching sessions and educational support for children.",
          ),

          EventCard(
            title: "Digital Literacy Workshop",
            date: "20 July 2026",
            location: "Online",
            description:
            "Helping students learn basic computer and digital skills.",
          ),

          EventCard(
            title: "Youth Leadership Program",
            date: "27 July 2026",
            location: "Ghaziabad",
            description:
            "Interactive workshops on leadership, confidence and communication.",
          ),

          EventCard(
            title: "Volunteer Induction Program",
            date: "1 August 2026",
            location: "Online",
            description:
            "Orientation session for students interested in volunteering.",
          ),
        ],
      ),
    );
  }
}

class EventCard extends StatelessWidget {
  final String title;
  final String date;
  final String location;
  final String description;

  const EventCard({
    super.key,
    required this.title,
    required this.date,
    required this.location,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3A3A3A),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "📅 $date",
              style: const TextStyle(color: Color(0xFF6B6B6B)),
            ),
            Text(
              "📍 $location",
              style: const TextStyle(color: Color(0xFF6B6B6B)),
            ),

            const SizedBox(height: 10),

            Text(
              description,
              style: const TextStyle(color: Color(0xFF6B6B6B)),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: const Color(0xFFF5EFE6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: const Column(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            color: Color(0xFF4F6F52),
                            size: 60,
                          ),
                          SizedBox(height: 15),
                          Text(
                            "Registration Successful 🎉",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF3A3A3A),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      content: const Text(
                        "You have successfully registered for this event. We look forward to seeing you there!",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFF6B6B6B)),
                      ),
                      actions: [
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              "OK",
                              style: TextStyle(
                                color: Color(0xFF4F6F52),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F6F52),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Register"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}