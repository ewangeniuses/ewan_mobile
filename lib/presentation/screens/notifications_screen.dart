import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      "id": 1,
      "title": "درس جديد",
      "message": "تم تعيين درس رياضيات جديد لك اليوم.",
      "time": "منذ دقيقتين",
      "type": "lesson",
      "priority": "high",
      "isRead": false,
      "actions": [
        {"label": "عرض", "type": "primary", "onTap": () {}}
      ]
    },
    {
      "id": 2,
      "title": "تم استلام دفعة",
      "message": "تم استلام دفعتك بقيمة \$40 بنجاح.",
      "time": "منذ ساعة",
      "type": "payment",
      "priority": "medium",
      "isRead": true,
      "actions": []
    },
    {
      "id": 3,
      "title": "تذكير",
      "message": "صف الفيزياء الخاص بك يبدأ خلال 30 دقيقة.",
      "time": "منذ 3 ساعات",
      "type": "reminder",
      "priority": "high",
      "isRead": false,
      "actions": [
        {"label": "غفوة", "type": "secondary", "onTap": () {}},
        {"label": "تجاهل", "type": "secondary", "onTap": () {}}
      ]
    },
    {
      "id": 4,
      "title": "تحديث النظام",
      "message": "يتوفر إصدار جديد من التطبيق.",
      "time": "أمس",
      "type": "system",
      "priority": "low",
      "isRead": true,
      "actions": [
        {"label": "تحديث", "type": "primary", "onTap": () {}}
      ]
    },
  ];

  void _markAsRead(int id) {
    setState(() {
      final index = _notifications.indexWhere((notif) => notif['id'] == id);
      if (index != -1) {
        _notifications[index]['isRead'] = true;
      }
    });
  }

  void _dismissNotification(int id) {
    setState(() {
      _notifications.removeWhere((notif) => notif['id'] == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n['isRead']).length;
    final theme = Theme.of(context);
    return Scaffold(
      
      appBar: AppBar(
        
        title: Column(
          children: [
            const Text(
              "الاشعارات",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            if (unreadCount > 0)
              Text(
                "$unreadCount غير مقروء",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade100,
                  fontWeight: FontWeight.w400,
                ),
              ),
          ],
        ),
        
        backgroundColor: theme.primaryColor,
        
        elevation: 0,
        shadowColor: Colors.black.withOpacity(0.1),
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: () {
                setState(() {
                  for (var notification in _notifications) {
                    notification['isRead'] = true;
                  }
                });
              },
              child: Text(
                "Mark all read",
                style: TextStyle(
                  color: theme.primaryColorLight,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                return _ModernNotificationCard(
                  notification: notification,
                  onMarkAsRead: () => _markAsRead(notification['id']),
                  onDismiss: () => _dismissNotification(notification['id']),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              size: 60,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "No notifications",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "You're all caught up!",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModernNotificationCard extends StatefulWidget {
  final Map<String, dynamic> notification;
  final VoidCallback onMarkAsRead;
  final VoidCallback onDismiss;

  const _ModernNotificationCard({
    required this.notification,
    required this.onMarkAsRead,
    required this.onDismiss,
  });

  @override
  State<_ModernNotificationCard> createState() => _ModernNotificationCardState();
}

class _ModernNotificationCardState extends State<_ModernNotificationCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    
    _slideAnim = Tween<double>(begin: 50, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
      ),
    );
    
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 1.0, curve: Curves.easeOut),
      ),
    );
    
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'lesson':
        return Icons.school_rounded;
      case 'payment':
        return Icons.payment_rounded;
      case 'reminder':
        return Icons.alarm_rounded;
      case 'system':
        return Icons.system_update_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'lesson':
        return Colors.blue;
      case 'payment':
        return Colors.green;
      case 'reminder':
        return Colors.orange;
      case 'system':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  Widget _buildActions(List actions) {
    if (actions.isEmpty) return const SizedBox.shrink();
    
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          ...actions.map<Widget>((action) {
            final isPrimary = action['type'] == 'primary';
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: isPrimary
                  ? FilledButton(
                      onPressed: action['onTap'],
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        action['label'],
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : OutlinedButton(
                      onPressed: action['onTap'],
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.grey.shade700,
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      child: Text(
                        action['label'],
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
            );
          }).toList(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final notif = widget.notification;
    final isRead = notif['isRead'] as bool;
    final type = notif['type'] as String;
    final priority = notif['priority'] as String;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _slideAnim.value),
          child: FadeTransition(
            opacity: _fadeAnim,
            child: Dismissible(
              key: Key(notif['id'].toString()),
              direction: DismissDirection.endToStart,
              background: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red.shade400,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: const Icon(
                  Icons.delete_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              onDismissed: (_) => widget.onDismiss(),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  border: isRead 
                      ? null 
                      : Border.all(
                          color: _getNotificationColor(type).withOpacity(0.2),
                          width: 1,
                        ),
                ),
                child: InkWell(
                  onTap: isRead ? null : widget.onMarkAsRead,
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Icon
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: _getNotificationColor(type).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _getNotificationIcon(type),
                                color: _getNotificationColor(type),
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Content
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          notif["title"],
                                          style: TextStyle(
                                            fontWeight: isRead ? FontWeight.w500 : FontWeight.w600,
                                            fontSize: 16,
                                            color: isRead 
                                                ? Colors.grey.shade700 
                                                : const Color(0xFF1E293B),
                                          ),
                                        ),
                                      ),
                                      if (!isRead && priority == 'high')
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: BoxDecoration(
                                            color: Colors.red.shade400,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notif["time"],
                                    style: TextStyle(
                                      color: Colors.grey.shade500,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    notif["message"],
                                    style: TextStyle(
                                      fontSize: 14,
                                      height: 1.4,
                                      color: isRead 
                                          ? Colors.grey.shade600 
                                          : Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        _buildActions(notif["actions"]),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}