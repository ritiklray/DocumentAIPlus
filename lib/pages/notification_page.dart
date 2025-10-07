import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  // Mock notifications; integrate with backend later.
  final List<_AppNotification> _items = [
    _AppNotification(
      title: 'Document verified',
      message: 'Business Registration Form has been verified.',
      time: '2m ago',
      isUnread: true,
      icon: Icons.verified_outlined,
      iconColor: Color(0xFF34A853),
    ),
    _AppNotification(
      title: 'Scan complete',
      message: 'Tax Identification Form scan finished. Proceed to form fill.',
      time: '1h ago',
      isUnread: true,
      icon: Icons.document_scanner_outlined,
      iconColor: Color(0xFF4285F4),
    ),
    _AppNotification(
      title: 'Reminder',
      message: 'Compliance checklist due this week.',
      time: 'Yesterday',
      isUnread: false,
      icon: Icons.event_note_outlined,
      iconColor: Color(0xFFFBBC04),
    ),
  ];

  void _markAllRead() {
    setState(() {
      for (final n in _items) {
        n.isUnread = false;
      }
    });
    // Pop with a result so the badge on Home can clear.
    Navigator.of(context).maybePop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: const Text(
              'Mark all read',
              style: TextStyle(color: Color(0xFF4285F4), fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final n = _items[index];
          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                setState(() {
                  n.isUnread = false;
                });
                // You can navigate to detail flow here if needed.
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(n.title),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9F0FE),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(n.icon, color: n.iconColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  n.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                n.time,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            n.message,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade800,
                              height: 1.4,
                            ),
                          ),
                          if (n.isUnread) ...[
                            const SizedBox(height: 8),
                            Row(
                              children: const [
                                _UnreadDot(),
                                SizedBox(width: 6),
                                Text(
                                  'New',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF4285F4),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemCount: _items.length,
      ),
    );
  }
}

class _UnreadDot extends StatelessWidget {
  const _UnreadDot();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 8,
      height: 8,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Color(0xFF4285F4),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _AppNotification {
  _AppNotification({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    required this.iconColor,
    this.isUnread = true,
  });

  final String title;
  final String message;
  final String time;
  final IconData icon;
  final Color iconColor;
  bool isUnread;
}
