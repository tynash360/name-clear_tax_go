import 'package:flutter/material.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.directions_car, 'title': 'Rides'},
    {'icon': Icons.payment, 'title': 'Payments'},
    {'icon': Icons.account_circle, 'title': 'Account'},
    {'icon': Icons.local_shipping, 'title': 'Deliveries'},
    {'icon': Icons.report_problem, 'title': 'Safety'},
    {'icon': Icons.more_horiz, 'title': 'Other'},
  ];

  final List<Map<String, String>> _faqs = [
    {
      'q': 'How do I cancel a ride?',
      'a':
          'Open the trip details and tap "Cancel". Cancellation fees may apply depending on timing.'
    },
    {
      'q': 'How can I request a receipt?',
      'a':
          'Receipts are emailed automatically. You can also request from trip details.'
    },
    {
      'q': 'What payment methods are supported?',
      'a': 'We accept cards, in-app wallets, and some local payment methods.'
    },
    {
      'q': 'How do I change my phone number?',
      'a':
          'Go to Account -> Profile and edit your phone number; verification may be required.'
    },
  ];

  List<Map<String, String>> get _filteredFaqs {
    if (_query.trim().isEmpty) return _faqs;
    final q = _query.toLowerCase();
    return _faqs
        .where((f) =>
            f['q']!.toLowerCase().contains(q) ||
            f['a']!.toLowerCase().contains(q))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showContactSheet() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Contact Support',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.chat_bubble_outline),
                label: const Text('Chat with Support'),
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.call),
                label: const Text('Call Support'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.email_outlined),
                label: const Text('Send Email'),
              ),
              const SizedBox(height: 12),
              Text('Typical response time: within 24 hours',
                  style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help Center'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {},
            tooltip: 'How it works',
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color:
                            Theme.of(context).inputDecorationTheme.fillColor ??
                                Colors.grey[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: Colors.grey),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              decoration: const InputDecoration(
                                hintText:
                                    'Search help articles, e.g. cancel ride',
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          if (_query.isNotEmpty)
                            GestureDetector(
                              onTap: () => _searchController.clear(),
                              child:
                                  const Icon(Icons.clear, color: Colors.grey),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _showContactSheet,
                    icon: const Icon(Icons.headset_mic),
                    label: const Text('Contact'),
                  ),
                ],
              ),
            ),

            // Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Popular Topics',
                      style: Theme.of(context).textTheme.titleMedium),
                  TextButton(onPressed: () {}, child: const Text('See all'))
                ],
              ),
            ),
            SizedBox(
              height: 110,
              child: ListView.separated(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final c = _categories[i];
                  return GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 110,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(c['icon'] as IconData,
                              size: 32, color: Theme.of(context).primaryColor),
                          const SizedBox(height: 8),
                          Text(c['title'] as String,
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // FAQs header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Frequently Asked',
                      style: Theme.of(context).textTheme.titleMedium),
                  Text('${_filteredFaqs.length} results',
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),

            // FAQs list
            Expanded(
              child: _filteredFaqs.isEmpty
                  ? Center(child: Text('No articles match your search.'))
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: _filteredFaqs.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final item = _filteredFaqs[i];
                        return Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          child: ExpansionTile(
                            title: Text(item['q']!),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text(item['a']!),
                              )
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showContactSheet,
        icon: const Icon(Icons.headset_mic),
        label: const Text('Contact Support'),
      ),
    );
  }
}
