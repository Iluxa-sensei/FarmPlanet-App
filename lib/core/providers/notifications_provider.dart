import 'package:flutter/foundation.dart';

class NotificationAlert {
  final String id;
  final String title;
  final String description;
  final String type;
  final String severity;
  final DateTime timestamp;
  final DateTime? expires;
  final String? action;
  final bool isRead;

  NotificationAlert({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.severity,
    required this.timestamp,
    this.expires,
    this.action,
    this.isRead = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'type': type,
      'severity': severity,
      'timestamp': timestamp.toIso8601String(),
      'expires': expires?.toIso8601String(),
      'action': action,
      'isRead': isRead,
    };
  }

  factory NotificationAlert.fromJson(Map<String, dynamic> json) {
    return NotificationAlert(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      type: json['type'],
      severity: json['severity'],
      timestamp: DateTime.parse(json['timestamp']),
      expires: json['expires'] != null ? DateTime.parse(json['expires']) : null,
      action: json['action'],
      isRead: json['isRead'] ?? false,
    );
  }
}

class NotificationsProvider extends ChangeNotifier {
  final List<NotificationAlert> _notifications = [];
  bool _isLoading = false;

  List<NotificationAlert> get notifications => _notifications;
  List<NotificationAlert> get unreadNotifications => 
      _notifications.where((n) => !n.isRead).toList();
  List<NotificationAlert> get activeNotifications => 
      _notifications.where((n) => n.expires == null || n.expires!.isAfter(DateTime.now())).toList();
  bool get isLoading => _isLoading;

  int get unreadCount => unreadNotifications.length;

  NotificationsProvider() {
    _generateMockNotifications();
  }

  void _generateMockNotifications() {
    _notifications.addAll([
      NotificationAlert(
        id: '1',
        title: '🌾 Field A - Week 3 Tasks',
        description: 'Soil testing and fertilizer application required. Day 2 of 7.',
        type: 'farming',
        severity: 'medium',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        expires: DateTime.now().add(const Duration(days: 5)),
        action: 'View Tasks',
      ),
      NotificationAlert(
        id: '2',
        title: '🌤️ Weather Alert',
        description: 'Rain expected in 24 hours. Adjust irrigation schedule.',
        type: 'weather',
        severity: 'high',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        expires: DateTime.now().add(const Duration(hours: 23)),
        action: 'View Forecast',
      ),
      NotificationAlert(
        id: '3',
        title: '🌱 Harvest Time!',
        description: 'Field B is ready for harvest. Check grain moisture levels.',
        type: 'harvest',
        severity: 'high',
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        action: 'Plan Harvest',
      ),
      NotificationAlert(
        id: '4',
        title: '⚠️ Geomagnetic Storm Watch',
        description: 'Kp-index forecast to reach 6. Minor fluctuations possible.',
        type: 'space_weather',
        severity: 'medium',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        expires: DateTime.now().add(const Duration(hours: 12)),
        action: 'Monitor',
      ),
      NotificationAlert(
        id: '5',
        title: '💧 Irrigation Complete',
        description: 'Field C irrigation cycle finished successfully.',
        type: 'irrigation',
        severity: 'low',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        action: 'View Report',
      ),
    ]);
  }

  void markAsRead(String notificationId) {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = NotificationAlert(
        id: _notifications[index].id,
        title: _notifications[index].title,
        description: _notifications[index].description,
        type: _notifications[index].type,
        severity: _notifications[index].severity,
        timestamp: _notifications[index].timestamp,
        expires: _notifications[index].expires,
        action: _notifications[index].action,
        isRead: true,
      );
      notifyListeners();
    }
  }

  void markAllAsRead() {
    for (int i = 0; i < _notifications.length; i++) {
      if (!_notifications[i].isRead) {
        _notifications[i] = NotificationAlert(
          id: _notifications[i].id,
          title: _notifications[i].title,
          description: _notifications[i].description,
          type: _notifications[i].type,
          severity: _notifications[i].severity,
          timestamp: _notifications[i].timestamp,
          expires: _notifications[i].expires,
          action: _notifications[i].action,
          isRead: true,
        );
      }
    }
    notifyListeners();
  }

  void deleteNotification(String notificationId) {
    _notifications.removeWhere((n) => n.id == notificationId);
    notifyListeners();
  }

  void clearAllNotifications() {
    _notifications.clear();
    notifyListeners();
  }

  void addNotification(NotificationAlert notification) {
    _notifications.insert(0, notification);
    notifyListeners();
  }

  Future<void> refreshNotifications() async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Add a new mock notification
    addNotification(NotificationAlert(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: '🔄 Data Updated',
      description: 'Farm data synchronized successfully.',
      type: 'system',
      severity: 'low',
      timestamp: DateTime.now(),
    ));

    _isLoading = false;
    notifyListeners();
  }
}
