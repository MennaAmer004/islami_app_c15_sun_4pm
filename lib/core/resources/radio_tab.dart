import 'package:flutter/material.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int selectedTab = 0;

  List<Map<String, dynamic>> radioStations = [
    {'name': 'Radio Ibrahim Al-Akdar', 'isPlaying': true},
    {'name': 'Radio Al-Qaria Yassen', 'isPlaying': false},
    {'name': 'Radio Ahmed Al-trabulsi', 'isPlaying': true},
    {'name': 'Radio Addokali Mohammad Alalim', 'isPlaying': true},
  ];

  List<Map<String, dynamic>> reciters = [
    {'name': 'Ibrahim Al-Akdar', 'isPlaying': true},
    {'name': 'Akram Alalaqmi', 'isPlaying': false},
    {'name': 'Majed Al-Enezi', 'isPlaying': false},
    {'name': 'Malik shaibat Alhamed', 'isPlaying': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔹 Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/radio_background.png',
              fit: BoxFit.cover,
            ),
          ),

          // 🔹 Main Content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Image.asset('assets/images/islami.png', height: 150),
                const SizedBox(height: 10),
                buildTabBar(),
                const SizedBox(height: 20),
                Expanded(child: buildListContent()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Toggle Tabs: Radio / Reciters
  Widget buildTabBar() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [tabButton("Radio", 0), tabButton("Reciters", 1)],
      ),
    );
  }

  Widget tabButton(String title, int index) {
    bool isSelected = selectedTab == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF4D58D) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // 🔹 Cards list (Radio or Reciters)
  Widget buildListContent() {
    final items = selectedTab == 0 ? radioStations : reciters;

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFF4D58D),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Opacity(
                        opacity: 0.95,
                        child: Image.asset(
                          'assets/images/mosque.png',
                          height: 30,
                          fit: BoxFit.fitWidth,
                          alignment: Alignment.bottomLeft,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.8),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        item['isPlaying'] ? Icons.pause : Icons.play_arrow,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
