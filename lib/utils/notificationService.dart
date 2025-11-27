class NotificationService {
  static final List<Map<String, dynamic>> _notifications = [];

  static List<Map<String, dynamic>> get notifications => _notifications;

  static void addNotification(Map<String, dynamic> notif) {
    _notifications.insert(0, notif); // tambahkan di awal
  }

  static void clearNotifications() {
    _notifications.clear();
  }
}
