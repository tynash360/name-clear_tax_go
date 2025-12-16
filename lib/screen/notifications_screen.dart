// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Your driver is arriving',
      'body': 'John Moyo is 2 mins away. Car: Toyota Corolla',
      'time': '2m',
      'read': false,
    },
    {
      'title': 'Special offer',
      'body': 'Get 20% off your next 3 rides',
      'time': '1d',
      'read': false,
    },
    {
      'title': 'Receipt: Ride to Airport',
      'body': 'Your card was charged \$12.00',
      'time': '3d',
      'read': true,
    },
  ];

  void _markAllRead() {
    setState(() {
      for (var n in _notifications) {
        n['read'] = true;
      }
    });
  }

  void _clearAll() {
    setState(() => _notifications.clear());
  }

  void _toggleRead(int index) {
    setState(() {
      _notifications[index]['read'] = !_notifications[index]['read'];
    });
  }

  void _showNotificationDetail(Map<String, dynamic> n) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(n['title'],
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(n['body']),
            const SizedBox(height: 12),
            Text(n['time'], style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Close')),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => n['read'] == false).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (_notifications.isNotEmpty)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read',
                  style: TextStyle(color: Colors.white)),
            ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: _notifications.isEmpty
                ? null
                : () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Clear all notifications?'),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('Cancel')),
                          TextButton(
                              onPressed: () {
                                Navigator.pop(ctx);
                                _clearAll();
                              },
                              child: const Text('Clear',
                                  style: TextStyle(color: Colors.red))),
                        ],
                      ),
                    );
                  },
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.notifications_off_outlined,
                      size: 68, color: Colors.black12),
                  SizedBox(height: 12),
                  Text('No notifications',
                      style: TextStyle(color: Colors.black54)),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: _notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (ctx, i) {
                final n = _notifications[i];
                return Dismissible(
                  key: ValueKey(n['title'] + n['time'] + i.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.centerRight,
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) =>
                      setState(() => _notifications.removeAt(i)),
                  child: ListTile(
                    tileColor:
                        n['read'] ? null : Colors.yellow.withOpacity(0.12),
                    leading: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        CircleAvatar(
                            backgroundColor: Colors.grey[200],
                            child: Icon(Icons.notifications,
                                color: Colors.black54)),
                        if (!n['read'])
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: Colors.white, width: 1.5)),
                            ),
                          ),
                      ],
                    ),
                    title: Text(n['title'],
                        style: TextStyle(
                            fontWeight: n['read']
                                ? FontWeight.normal
                                : FontWeight.bold)),
                    subtitle: Text(n['body'],
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    trailing: SizedBox(
                      width: 72,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(n['time'],
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.black54)),
                          const SizedBox(height: 6),
                          SizedBox(
                            height: 32,
                            width: 32,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints.tightFor(
                                width: 32,
                                height: 32,
                              ),
                              icon: Icon(
                                n['read']
                                    ? Icons.mark_email_read
                                    : Icons.mark_email_unread,
                                size: 18,
                              ),
                              onPressed: () => _toggleRead(i),
                            ),
                          ),
                        ],
                      ),
                    ),
                    onTap: () {
                      if (!n['read']) _toggleRead(i);
                      _showNotificationDetail(n);
                    },
                  ),
                );
              },
            ),
      floatingActionButton: unreadCount > 0
          ? FloatingActionButton.extended(
              onPressed: _markAllRead,
              icon: const Icon(Icons.mark_email_read),
              label: Text('Mark $unreadCount read'),
            )
          : null,
    );
  }
}
