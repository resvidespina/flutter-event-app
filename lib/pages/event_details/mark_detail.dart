import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MarkDetailPage extends StatelessWidget {
  const MarkDetailPage({super.key});

  Future<void> _launchMoreInfo() async {
    final Uri url = Uri.parse(
      'https://dyandraglobal.com/id/event/mark-the-firstfruit-face-to-face-album-sign-event-jakarta-2/',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch \$url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Mark Album Sign Event", textAlign: TextAlign.center, style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("assets/banner2.jpg", fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            const Text(
              "Mark - The FirstFruit Face-to-Face Album Sign Event",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const Text(
              "Come meet Mark in a special face-to-face album sign event! This is your chance to interact directly with your favorite idol in an unforgettable fan experience.\n\nLayout details are available in the image below.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: _launchMoreInfo,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                ),
                child: const Text(
                  "More Info →",
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
