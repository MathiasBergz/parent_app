import 'package:flutter/material.dart';
import 'package:parent_app/services/auth_service.dart';
import 'package:parent_app/services/notification_service.dart';
import 'package:parent_app/widgets/notification_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _authService = AuthService();
  final _notificationService = NotificationService();
  late String _selectedChildId;

  @override
  void initState() {
    super.initState();
    final children = _authService.currentUser?.childrenIds ?? [];
    _selectedChildId = children.isNotEmpty ? children.first : '';
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = _authService.currentUser;
    final children = currentUser?.childrenIds ?? [];
    final notifications = _notificationService.getNotifications(_selectedChildId);
    final unreadCount = _notificationService.getTotalUnreadCount(children);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SchoolNotify'),
        elevation: 0,
        backgroundColor: Colors.blue.shade700,
        actions: [
          if (unreadCount > 0)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$unreadCount',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            PopupMenuButton<String>(
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'profile',
                child: Text('Perfil'),
              ),
              const PopupMenuItem<String>(
                value: 'settings',
                child: Text('Configurações'),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'logout',
                child: Text('Sair'),
              ),
            ],
            onSelected: (String value) {
              if (value == 'profile') {
                Navigator.of(context).pushNamed('/profile');
              } else if (value == 'settings') {
                Navigator.of(context).pushNamed('/settings');
              } else if (value == 'logout') {
                _authService.logout();
                Navigator.of(context).pushReplacementNamed('/login');
              }
            },
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Header com saudação
          SliverToBoxAdapter(
            child: Container(
              color: Colors.blue.shade700,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Olá, ${currentUser?.name.split(' ').first}! 👋',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Acompanhe as notificações da escola',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue.shade100,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Seletor de filhos
          if (children.length > 1)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selecione o aluno:',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (int i = 0; i < children.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: FilterChip(
                                selected: _selectedChildId == children[i],
                                label: Text('Filho ${i + 1}'),
                                onSelected: (selected) {
                                  if (selected) {
                                    setState(() {
                                      _selectedChildId = children[i];
                                    });
                                  }
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Lista de notificações
          if (notifications.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.notifications_none,
                      size: 64,
                      color: Colors.grey.shade300,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Nenhuma notificação',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final notification = notifications[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: NotificationCard(
                      notification: notification,
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          '/notification-detail',
                          arguments: notification.id,
                        );
                      },
                    ),
                  );
                },
                childCount: notifications.length,
              ),
            ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 16)),
        ],
      ),
    );
  }
}
