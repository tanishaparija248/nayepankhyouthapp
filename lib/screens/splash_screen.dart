import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF5EFE6),
              Color(0xFFE8DFD3),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0XFF4F6F52).withOpacity(0.12),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF4F6F52).withOpacity(0.25),
                  width: 1.5,
                ),
              ),
              child: const Icon(
                Icons.school_rounded,
                color: Color(0XFF456F52),
                size: 80,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "NayePankh Foundation",
              style: TextStyle(
                color: Color(0XFF3A3A3A),
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 10),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 34),
              child: Text(
                "Empowering Youth Through Learning, Opportunities & Community Service",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0XFF6B6B6B),
                  fontSize: 12,
                ),
              ),
            ),

            const SizedBox(height: 50),

            SizedBox(
              width: 35,
              height: 35,
              child: CircularProgressIndicator(
                strokeWidth: 4,
                color: Color(0XFF4F6F52),
              ),
            )
          ],
        ),
      ),
    );
  }
}
