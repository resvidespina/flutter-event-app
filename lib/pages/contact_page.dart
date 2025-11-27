import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController subjectController = TextEditingController();
    final TextEditingController messageController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Contact Us",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Container(width: 60, height: 3, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              "If you have any questions, you can contact with us so that we can give you a satisfying answer. "
              "Subscribe to our newsletter to get our latest news and events.",
              style: TextStyle(color: Colors.white70, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // 📝 Input Fields (vertikal semua)
            _buildInputField("Your Name", nameController),
            const SizedBox(height: 12),
            _buildInputField("Your Email", emailController),
            const SizedBox(height: 12),
            _buildInputField("Your Phone Number", phoneController),
            const SizedBox(height: 12),
            _buildInputField("Subject", subjectController),
            const SizedBox(height: 12),

            // 📩 Message Input
            TextFormField(
              controller: messageController,
              maxLines: 5,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Your Message",
                labelStyle: const TextStyle(color: Colors.white70),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ✅ Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: Colors.grey[900],
                      title: const Text(
                        "Success",
                        style: TextStyle(color: Colors.white),
                      ),
                      content: const Text(
                        "Your message has been sent successfully!",
                        style: TextStyle(color: Colors.white70),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("OK", style: TextStyle(color: Colors.redAccent)),
                        ),
                      ],
                    ),
                  );

                  nameController.clear();
                  emailController.clear();
                  phoneController.clear();
                  subjectController.clear();
                  messageController.clear();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Send Message",
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 40),

            // 🔻 Contact Info
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Contact Info", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Icon(Icons.email, color: Colors.white70),
                SizedBox(width: 8),
                Text("info@promotor.com", style: TextStyle(color: Colors.white70)),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Icon(Icons.phone, color: Colors.white70),
                SizedBox(width: 8),
                Text("+62 812-3456-7890", style: TextStyle(color: Colors.white70)),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Icon(Icons.location_on, color: Colors.white70),
                SizedBox(width: 8),
                Text("Jl. Promotor No. 123, Jakarta Selatan", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white10,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
    );
  }
}
