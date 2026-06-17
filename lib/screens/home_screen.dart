import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'events_screen.dart';
import 'volunteer_screen.dart';
import 'opportunities_screen.dart';
import 'certificates_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> images = [
      'https://images.unsplash.com/photo-1542810634-71277d95dcbb',
      'https://images.unsplash.com/photo-1517048676732-d65bc937f952',
      'https://images.unsplash.com/photo-1522202176988-66273c2fd55f',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF5EFE6),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "NayePankh Youth Hub",
          style: TextStyle(
            color: Color(0xFF3A3A3A),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Welcome Back 👋",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Empowering Students Through Learning & Community Impact",
                style: TextStyle(
                  color: Color(0xFF6B6B6B),
                ),
              ),

              const SizedBox(height: 20),

              CarouselSlider(
                options: CarouselOptions(
                  height: 200,
                  autoPlay: true,
                  enlargeCenterPage: true,
                ),
                items: images.map((url) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      url,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              const Text(
                "Impact Statistics",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  statCard("5000+", "Students"),
                  statCard("100+", "Events"),
                  statCard("500+", "Volunteers"),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Quick Actions",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
                children: [

                  actionCard(
                    context,
                    Icons.event,
                    "Events",
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EventsScreen(),
                        ),
                      );
                    },
                  ),

                  actionCard(
                    context,
                    Icons.volunteer_activism,
                    "Volunteer",
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const VolunteerScreen(),
                        ),
                      );
                    },
                  ),

                  actionCard(
                    context,
                    Icons.work,
                    "Opportunities",
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OpportunitiesScreen(),
                        ),
                      );
                    },
                  ),

                  actionCard(
                    context,
                    Icons.workspace_premium,
                    "Certificates",
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CertificatesScreen(),
                        ),
                      );
                    },
                  ),

                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Featured Campaigns",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              campaignCard(
                "Education Drive",
                Icons.school,
                    () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Education Drive details coming soon!"),
                    ),
                  );
                },
              ),

              campaignCard(
                "Skill Development",
                Icons.lightbulb,
                    () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Skill Development details coming soon!"),
                    ),
                  );
                },
              ),

              campaignCard(
                "Community Outreach",
                Icons.people,
                    () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Community Outreach details coming soon!"),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget statCard(String value, String title) {
    return Expanded(
      child: Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: Color(0xFF4F6F52),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF6B6B6B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

Widget actionCard(
BuildContext context,
IconData icon,
String title,
VoidCallback onTap,
) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(15),
    child: Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 40,
            color: Color(0xFF4F6F52),
          ),
          const SizedBox(height: 10),
          Text(title),
        ],
      ),
    ),
  );
}

  Widget campaignCard(
      String title,
      IconData icon,
      VoidCallback onTap,
      ) {
    return InkWell(
        onTap: onTap,
        child: Card(
          color: Colors.white,
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Icon(
              icon,
              color: Color(0xFF4F6F52),
            ),
            title: Text(title),
            trailing: const Icon(Icons.arrow_forward_ios),
          ),
        ),
    );
  }
}
