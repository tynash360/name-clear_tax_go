// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class TripHistoryScreen extends StatefulWidget {
  const TripHistoryScreen({super.key});

  @override
  State<TripHistoryScreen> createState() => _TripHistoryScreenState();
}

class _TripHistoryScreenState extends State<TripHistoryScreen> {
  final List<Map<String, dynamic>> _items = [
    {
      'type': 'ride',
      'title': 'Ride to Vainona',
      'date': 'Dec 14, 2025',
      'time': '09:12',
      'amount': '-3.50',
      'status': 'Completed',
      'details':
          'Pickup: Nelson Mandela Ave\nDropoff: Vainona\nDistance: 2.3 km\nDuration: 8 min'
    },
    {
      'type': 'topup',
      'title': 'Top-up',
      'date': 'Dec 10, 2025',
      'time': '16:20',
      'amount': '+10.00',
      'status': 'Completed',
      'details': 'Top up via Visa ••••4242'
    },
    {
      'type': 'ride',
      'title': 'Ride to Airport',
      'date': 'Dec 08, 2025',
      'time': '11:40',
      'amount': '-12.00',
      'status': 'Completed',
      'details':
          'Pickup: Avondale\nDropoff: Airport\nDistance: 18.5 km\nDuration: 25 min'
    },
  ];

  String _filter = 'all';
  String _query = '';

  List<Map<String, dynamic>> get _filtered {
    return _items.where((it) {
      if (_filter != 'all' && it['type'] != _filter) return false;
      if (_query.isNotEmpty) {
        final q = _query.toLowerCase();
        return (it['title'] as String).toLowerCase().contains(q) ||
            (it['date'] as String).toLowerCase().contains(q);
      }
      return true;
    }).toList();
  }

  void _showDetails(Map<String, dynamic> item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(item['title'],
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                Text(item['amount'],
                    style: TextStyle(
                        fontSize: 16,
                        color: item['amount'].startsWith('+')
                            ? Colors.green
                            : Colors.red)),
              ],
            ),
            const SizedBox(height: 8),
            Text('${item['date']} • ${item['time']}',
                style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 12),
            Text(item['details']),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(ctx),
              icon: const Icon(Icons.close),
              label: const Text('Close'),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFFFFC107);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip History'),
        backgroundColor: primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.download_outlined),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export CSV coming soon'))),
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Search trips or dates',
                        border: OutlineInputBorder(),
                        isDense: true),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                const SizedBox(width: 8),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.filter_list),
                  onSelected: (v) => setState(() => _filter = v),
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'all', child: Text('All')),
                    PopupMenuItem(value: 'ride', child: Text('Rides')),
                    PopupMenuItem(value: 'topup', child: Text('Top-ups')),
                  ],
                )
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await Future.delayed(const Duration(milliseconds: 700));
                // placeholder for real refresh
                setState(() {});
              },
              child: _filtered.isEmpty
                  ? ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: const [
                        SizedBox(height: 60),
                        Icon(Icons.history, size: 60, color: Colors.black12),
                        SizedBox(height: 12),
                        Center(
                            child: Text('No trips found',
                                style: TextStyle(color: Colors.black54))),
                      ],
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(12),
                      itemCount: _filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (ctx, i) {
                        final it = _filtered[i];
                        final isCredit =
                            it['amount'].toString().startsWith('+');
                        return Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: isCredit
                                  ? Colors.green.withOpacity(0.12)
                                  : Colors.red.withOpacity(0.12),
                              child: Icon(
                                  isCredit
                                      ? Icons.arrow_downward
                                      : Icons.local_taxi,
                                  color: isCredit ? Colors.green : Colors.red),
                            ),
                            title: Text(it['title']),
                            subtitle: Text('${it['date']} • ${it['time']}'),
                            trailing: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(it['amount'],
                                    style: TextStyle(
                                        color: isCredit
                                            ? Colors.green
                                            : Colors.red,
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text(it['status'],
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.black54)),
                              ],
                            ),
                            onTap: () => _showDetails(it),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
