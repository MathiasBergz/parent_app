enum NotificationPriority { low, medium, high, urgent }
enum NotificationCategory { academic, behavioral, event, health, general }

class SchoolNotification {
  final String id;
  final String childId;
  final String title;
  final String message;
  final String? description;
  final NotificationPriority priority;
  final NotificationCategory category;
  final DateTime createdAt;
  final DateTime? readAt;
  final String senderName;
  final String senderRole;
  final String? attachmentUrl;

  SchoolNotification({
    required this.id,
    required this.childId,
    required this.title,
    required this.message,
    this.description,
    this.priority = NotificationPriority.medium,
    this.category = NotificationCategory.general,
    required this.createdAt,
    this.readAt,
    required this.senderName,
    required this.senderRole,
    this.attachmentUrl,
  });

  bool get isRead => readAt != null;
  bool get isUnread => !isRead;

  SchoolNotification copyWith({
    DateTime? readAt,
  }) {
    return SchoolNotification(
      id: id,
      childId: childId,
      title: title,
      message: message,
      description: description,
      priority: priority,
      category: category,
      createdAt: createdAt,
      readAt: readAt ?? this.readAt,
      senderName: senderName,
      senderRole: senderRole,
      attachmentUrl: attachmentUrl,
    );
  }

  String get priorityLabel {
    switch (priority) {
      case NotificationPriority.low:
        return 'Baixa';
      case NotificationPriority.medium:
        return 'Média';
      case NotificationPriority.high:
        return 'Alta';
      case NotificationPriority.urgent:
        return 'Urgente';
    }
  }

  String get categoryLabel {
    switch (category) {
      case NotificationCategory.academic:
        return 'Acadêmico';
      case NotificationCategory.behavioral:
        return 'Comportamento';
      case NotificationCategory.event:
        return 'Eventos';
      case NotificationCategory.health:
        return 'Saúde';
      case NotificationCategory.general:
        return 'Geral';
    }
  }
}
