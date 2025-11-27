import 'package:flutter/material.dart';
import '../utils/session.dart';
import '../utils/notificationService.dart';
import 'login.dart';

/// TOP APP BAR
PreferredSizeWidget buildTopBar(BuildContext context, String title) {
  return AppBar(
    backgroundColor: Colors.black,
    elevation: 0,
    title: FutureBuilder<String?>(
      future: Session.getName(),
      builder: (context, snapshot) {
        String displayName = snapshot.data ?? '';
        return Text(
          "$title ${displayName.isNotEmpty ? "- Hi, $displayName" : ""}",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        );
      },
    ),
    actions: [
      // 🔔 NOTIFICATION ICON with RED DOT
      Stack(
        children: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {
              final notifications = NotificationService.notifications;

              if (notifications.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Belum ada notifikasi baru."),
                    duration: Duration(seconds: 2),
                    backgroundColor: Colors.grey,
                  ),
                );
                return;
              }

              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.black,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                builder: (_) => ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final notif = notifications[index];
                    return ListTile(
                      title: Text(
                        notif['title'],
                        style: const TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        notif['message'],
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: Text(
                        _formatTime(notif['timestamp']),
                        style: const TextStyle(color: Colors.white38, fontSize: 12),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Kamu memilih: ${notif['title']}"),
                            backgroundColor: Colors.blueGrey,
                          ),
                        );
                      },
                    );
                  },
                ),
              ).whenComplete(() {
                // 🔄 Clear notifications and refresh UI if needed
                NotificationService.notifications.clear();
              });
            },
          ),
          if (NotificationService.notifications.isNotEmpty)
            const Positioned(
              right: 11,
              top: 11,
              child: CircleAvatar(
                radius: 5,
                backgroundColor: Colors.red,
              ),
            ),
        ],
      ),

      const SizedBox(width: 8),

      // 🚪 LOGOUT BUTTON
      IconButton(
        icon: const Icon(Icons.logout, color: Colors.white),
        onPressed: () async {
          bool? confirm = await showDialog<bool>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text("Konfirmasi Logout"),
              content: const Text("Yakin ingin keluar dari aplikasi?"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text("Batal"),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("Logout"),
                ),
              ],
            ),
          );

          if (confirm == true) {
            await Session.clear();
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
              (route) => false,
            );
          }
        },
      ),

      const SizedBox(width: 12),
    ],
  );
}

/// BOTTOM NAVIGATION BAR
Widget buildBottomNavBar(int selectedIndex, Function(int) onTap) {
  return BottomNavigationBar(
    currentIndex: selectedIndex,
    onTap: onTap,
    backgroundColor: Colors.black,
    selectedItemColor: Colors.white,
    unselectedItemColor: Colors.grey,
    type: BottomNavigationBarType.fixed,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Event'),
      BottomNavigationBarItem(icon: Icon(Icons.music_note), label: 'Artist'),
      BottomNavigationBarItem(
        icon: CircleAvatar(
          backgroundColor: Colors.white,
          radius: 20,
          child: Icon(Icons.home, color: Colors.black),
        ),
        label: 'Home',
      ),
      BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: 'Contact'),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
    ],
  );
}

/// Format time for notification
String _formatTime(DateTime dt) {
  final time = dt.toLocal();
  return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
}
