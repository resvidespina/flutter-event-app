import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NCTWishDetailPage extends StatelessWidget {
  const NCTWishDetailPage({super.key});

  void _launchTicketUrl() async {
    final url = Uri.parse("https://dyandraglobal.com/id/event/nct-wish-2/");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch \$url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("NCT WISH Tour 2025", textAlign: TextAlign.center, style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("assets/banner3.jpg", fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            const Text(
              "NCT WISH Tour 2025 in Jakarta",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const Text(
              "Don't miss the unforgettable performances of NCT WISH as they bring their tour to Jakarta!",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 16),
            const Text(
              "The seatplan for the event is shown below:",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("assets/seatplan3.png", fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: _launchTicketUrl,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                ),
                child: const Text(
                  "Buy Ticket  →",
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
