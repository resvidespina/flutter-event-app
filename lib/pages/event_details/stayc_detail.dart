import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class StaycDetailPage extends StatelessWidget {
  const StaycDetailPage({super.key});

  Future<void> _launchTicketUrl() async {
    final Uri url = Uri.parse('https://dyandraglobal.com/event/stay-c/');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("STAYC Live Concert 2025", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("assets/banner4.jpg", fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            const Text(
              "STAYC Live Concert 2025",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const Text(
              "Get ready for an unforgettable night with STAYC, performing their biggest hits and exclusive stages just for SWITH Indonesia! "
              "Seatplan information is available in the image below. ",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("assets/seatplan4.jpg", fit: BoxFit.cover),
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: _launchTicketUrl,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                ),
                child: const Text(
                  "Buy Ticket →",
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
