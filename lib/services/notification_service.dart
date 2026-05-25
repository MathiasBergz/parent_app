import 'package:parent_app/models/notification.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() {
    return _instance;
  }

  NotificationService._internal();

  final List<SchoolNotification> _notifications = [
    SchoolNotification(
      id: 'notif_001',
      childId: 'child_001',
      title: 'Boletim de Desempenho',
      message: 'O boletim do seu filho foi divulgado. Média: 8.5',
      description: 'Seu filho teve um excelente desempenho neste período.',
      priority: NotificationPriority.high,
      category: NotificationCategory.academic,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      senderName: 'Profa. Maria',
      senderRole: 'Professora de Português',
    ),
    SchoolNotification(
      id: 'notif_002',
      childId: 'child_001',
      title: 'Aviso de Pagamento',
      message: 'Mensalidade vencida. Por favor, realizar pagamento até 10/06.',
      priority: NotificationPriority.urgent,
      category: NotificationCategory.general,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      senderName: 'Coordenação',
      senderRole: 'Setor Administrativo',
      readAt: DateTime.now().subtract(const Duration(hours: 20)),
    ),
    SchoolNotification(
      id: 'notif_003',
      childId: 'child_002',
      title: 'Comportamento em Sala',
      message: 'Seu filho foi orientado sobre comportamento em sala de aula.',
      priority: NotificationPriority.medium,
      category: NotificationCategory.behavioral,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      senderName: 'Prof. Carlos',
      senderRole: 'Professor de Matemática',
    ),
    SchoolNotification(
      id: 'notif_004',
      childId: 'child_001',
      title: 'Festa Junina 2026',
      message: 'Convite para a Festa Junina - 15 de junho. Ingressos à venda!',
      priority: NotificationPriority.low,
      category: NotificationCategory.event,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      senderName: 'Equipe de Eventos',
      senderRole: 'Eventos',
    ),
  ];

  List<SchoolNotification> getNotifications(String childId) {
    return _notifications.where((n) => n.childId == childId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  List<SchoolNotification> getUnreadNotifications(String childId) {
    return getNotifications(childId).where((n) => n.isUnread).toList();
  }

  SchoolNotification? getNotificationById(String id) {
    try {
      return _notifications.firstWhere((n) => n.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<void> markAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(
        readAt: DateTime.now(),
      );
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _notifications.removeWhere((n) => n.id == notificationId);
  }

  int getUnreadCount(String childId) {
    return getUnreadNotifications(childId).length;
  }

  int getTotalUnreadCount(List<String> childrenIds) {
    return childrenIds.fold(
      0,
      (total, childId) => total + getUnreadCount(childId),
    );
  }
}
