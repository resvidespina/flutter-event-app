import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NCTDreamDetailPage extends StatelessWidget {
  const NCTDreamDetailPage({super.key});

  void _launchTicketUrl() async {
    final Uri url = Uri.parse('http://dyandraglobalstore.com/');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "NCT Dream Tour The Dream Show 4",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("assets/banner1.jpg", fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            const Text(
              "NCT Dream Tour The Dream Show 4 : Dream The Future 2025 in Jakarta",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const Text(
              "Some moments feel like a dream, but not all dreams fade when you wake up. "
              "‘Cause when a dream means so much, it always finds its way back 💚",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 10),
            const Text(
              "Yup! NCT DREAM is coming back even bigger, and your seats to the dream are finally here. "
              "Be ready to grab your tickets at dyandraglobalstore.com!",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 10),
            const Text(
              "The seatplan is available in the image below.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("assets/seatplan1.jpg", fit: BoxFit.cover),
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
