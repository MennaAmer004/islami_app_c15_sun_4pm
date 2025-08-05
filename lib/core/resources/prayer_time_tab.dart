import 'package:flutter/material.dart';

class PrayerTimeTab extends StatelessWidget {
  const PrayerTimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/time_background.png',
              fit: BoxFit.cover,
            ),
          ),

          // Main Content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 5),
                  Image.asset('assets/images/islami.png', height: 150),
                  const SizedBox(height: 20),

                  // Prayer Time Card
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF856B3F),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              "16 Jul, 2024",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              "Pray Time",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "09 Muh, 1446",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Text("Tuesday", style: TextStyle(fontSize: 16)),
                        const SizedBox(height: 16),

                        // Prayer Times Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: const [
                            PrayerTimeItem(title: 'Fajr', time: '04:04 AM'),
                            PrayerTimeItem(title: 'Dhuhr', time: '01:01 PM'),
                            PrayerTimeItem(title: 'ASR', time: '04:38 PM'),
                            PrayerTimeItem(title: 'Maghrib', time: '07:57 PM'),
                            PrayerTimeItem(title: 'Isha', time: '09:24 PM'),
                          ],
                        ),

                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              "Next Pray - 02:32",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Icon(Icons.notifications_active_outlined),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Azkar Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: const [
                        Text(
                          "Azkar",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        // Evening Azkar
                        Expanded(
                          child: AzkarCard(
                            imagePath: 'assets/images/evening_time.png',
                            title: 'Evening Azkar',
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Morning Azkar
                        Expanded(
                          child: AzkarCard(
                            imagePath: 'assets/images/morning_time.png',
                            title: 'Morning Azkar',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PrayerTimeItem extends StatelessWidget {
  final String title;
  final String time;

  const PrayerTimeItem({super.key, required this.title, required this.time});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}

class AzkarCard extends StatelessWidget {
  final String imagePath;
  final String title;

  const AzkarCard({super.key, required this.imagePath, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        children: [
          Image.asset(imagePath, height: 90),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
