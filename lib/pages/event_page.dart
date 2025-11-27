import 'package:flutter/material.dart';
import '../app_topbar.dart';
import 'home_page.dart';

class EventPage extends StatefulWidget {
  final int initialIndex;
  const EventPage({super.key, this.initialIndex = 0});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  String selectedCategory = 'Concert';

  final List<Map<String, dynamic>> categories = [
    {"label": "Concert", "icon": Icons.music_note},
    {"label": "Bazar", "icon": Icons.storefront},
  ];

  final List<Map<String, String>> allEvents = [
    // Concert
    {"image": "assets/pevent1.jpg", "date": "12", "month": "May", "category": "Concert"},
    {"image": "assets/pevent2.jpg", "date": "21", "month": "Jun", "category": "Concert"},
    {"image": "assets/pevent3.jpg", "date": "27", "month": "Mar", "category": "Concert"},
    {"image": "assets/pevent4.jpg", "date": "12", "month": "Jul", "category": "Concert"},
    {"image": "assets/pevent5.jpg", "date": "12", "month": "Dec", "category": "Concert"},
    {"image": "assets/pevent6.jpg", "date": "17", "month": "Aug", "category": "Concert"},
    {"image": "assets/pevent7.jpg", "date": "25", "month": "Feb", "category": "Concert"},
    {"image": "assets/pevent8.jpg", "date": "10", "month": "Aug", "category": "Concert"},
    {"image": "assets/pevent9.jpg", "date": "15", "month": "Nov", "category": "Concert"},
    // Bazar
    {"image": "assets/pevent11.png", "date": "26-28", "month": "Mei", "category": "Bazar"},
    {"image": "assets/pevent12.png", "date": "3-5", "month": "Jun", "category": "Bazar"},
    {"image": "assets/pevent13.png", "date": "24-26", "month": "Jun", "category": "Bazar"},
    {"image": "assets/pevent14.png", "date": "24-26", "month": "Jun", "category": "Bazar"},
    {"image": "assets/pevent15.png", "date": "6-8", "month": "Aug", "category": "Bazar"},
    {"image": "assets/pevent16.png", "date": "10-13", "month": "Jun", "category": "Bazar"},
    {"image": "assets/pevent17.png", "date": "26-28", "month": "Mei", "category": "Bazar"},
    {"image": "assets/pevent18.png", "date": "26-28", "month": "Mei", "category": "Bazar"},
    {"image": "assets/pevent19.png", "date": "2-4", "month": "Jul", "category": "Bazar"},
  ];

  @override
  Widget build(BuildContext context) {
    final filteredEvents = allEvents.where((e) => e['category'] == selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 20),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
            child: Column(
              children: const [
                Text(
                  "Past Events",
                  style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                SizedBox(
                  width: 60,
                  height: 3,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: Colors.red),
                  ),
                ),
              ],
            ),
          ),

          // Category Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 10,
              children: categories.map((category) {
                final isSelected = selectedCategory == category['label'];
                return GestureDetector(
                  onTap: () => setState(() => selectedCategory = category['label']),
                  child: Container(
                    width: 80,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.red : Colors.white10,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected ? Colors.redAccent : Colors.white24,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(category['icon'], color: isSelected ? Colors.white : Colors.white54, size: 20),
                        const SizedBox(height: 4),
                        Text(
                          category['label'],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 16),

          // Grid
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredEvents.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                final event = filteredEvents[index];
                return AspectRatio(
                  aspectRatio: 9 / 16,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          event['image']!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      Positioned(
                        top: 6,
                        right: 6,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                event['date']!,
                                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                event['month']!,
                                style: const TextStyle(color: Colors.white70, fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
