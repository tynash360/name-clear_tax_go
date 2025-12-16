// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  double _balance = 23.50;
  final List<Map<String, String>> _transactions = [
    {'title': 'Ride to Vainona', 'date': 'Dec 14', 'amount': '-3.50'},
    {'title': 'Top-up', 'date': 'Dec 10', 'amount': '+10.00'},
    {'title': 'Ride to Airport', 'date': 'Dec 08', 'amount': '-12.00'},
  ];

  void _showTopUpSheet() {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Top up balance',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                children: [20, 50, 100].map((amt) {
                  return OutlinedButton(
                    onPressed: () {
                      setState(() => _balance += amt.toDouble());
                      Navigator.pop(ctx);
                    },
                    child: Text('+\$${amt.toString()}'),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  setState(() => _balance += 5);
                  Navigator.pop(ctx);
                },
                child: const Text('Top up \$5'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAddCard() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add card'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            TextField(decoration: InputDecoration(labelText: 'Card number')),
            TextField(decoration: InputDecoration(labelText: 'Expiry (MM/YY)')),
            TextField(decoration: InputDecoration(labelText: 'CVV')),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Save')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color primary = Color(0xFFFFC107);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallet'),
        backgroundColor: primary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Balance card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient:
                  LinearGradient(colors: [primary, primary.withOpacity(0.8)]),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(color: primary.withOpacity(0.2), blurRadius: 10)
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Wallet balance',
                    style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 8),
                Text('\$${_balance.toStringAsFixed(2)}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ElevatedButton.icon(
                        onPressed: _showTopUpSheet,
                        icon: const Icon(Icons.add),
                        label: const Text('Top up')),
                    const SizedBox(width: 12),
                    OutlinedButton.icon(
                        onPressed: _showAddCard,
                        icon: const Icon(Icons.credit_card),
                        label: const Text('Add card')),
                  ],
                )
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Payment methods
          const Text('Payment methods',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.credit_card),
              title: const Text('Visa •••• 4242'),
              subtitle: const Text('Expires 12/26'),
              trailing:
                  TextButton(onPressed: () {}, child: const Text('Remove')),
            ),
          ),

          const SizedBox(height: 18),

          // Transactions
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Recent activity',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text('All', style: TextStyle(color: Colors.blue))
              ]),
          const SizedBox(height: 8),
          ..._transactions.map((t) {
            final isCredit = t['amount']!.startsWith('+');
            return Card(
              child: ListTile(
                title: Text(t['title']!),
                subtitle: Text(t['date']!),
                trailing: Text(t['amount']!,
                    style: TextStyle(
                        color: isCredit ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold)),
              ),
            );
          }),
        ],
      ),
    );
  }
}
