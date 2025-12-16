import 'package:flutter/material.dart';

class IntercityScreen extends StatefulWidget {
  const IntercityScreen({super.key});

  @override
  State<IntercityScreen> createState() => _IntercityScreenState();
}

class _IntercityScreenState extends State<IntercityScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  DateTime? _date;
  int _passengers = 1;
  bool _searching = false;

  List<Map<String, dynamic>> _results = [];

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _swapLocations() {
    final a = _fromController.text;
    setState(() {
      _fromController.text = _toController.text;
      _toController.text = a;
    });
  }

  void _performSearch() async {
    if (_fromController.text.trim().isEmpty ||
        _toController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Please enter both origin and destination')));
      return;
    }
    setState(() {
      _searching = true;
      _results = [];
    });

    await Future.delayed(const Duration(milliseconds: 450));

    // Generate sample results
    final randomTimes = ['07:00', '09:30', '12:45', '15:20', '19:10'];
    final prices = ['₦4,500', '₦5,200', '₦6,000', '₦3,900'];
    final drivers = ['Alex', 'Maria', 'Tim', 'Sana'];

    final List<Map<String, dynamic>> generated = List.generate(
        4,
        (i) => {
              'driver': drivers[i % drivers.length],
              'price': prices[i % prices.length],
              'depart': randomTimes[i % randomTimes.length],
              'duration': '${3 + i}h ${10 + i * 5}m',
              'seats': 4 - i,
            });

    setState(() {
      _results = generated;
      _searching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Intercity'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('City to City Rides',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Search and compare intercity offers from drivers.'),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _fromController,
                            decoration: const InputDecoration(
                              labelText: 'From',
                              prefixIcon: Icon(Icons.location_on_outlined),
                            ),
                          ),
                        ),
                        IconButton(
                            onPressed: _swapLocations,
                            icon: const Icon(Icons.swap_horiz)),
                        Expanded(
                          child: TextField(
                            controller: _toController,
                            decoration: const InputDecoration(
                              labelText: 'To',
                              prefixIcon: Icon(Icons.flag_outlined),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: _pickDate,
                            child: InputDecorator(
                              decoration: const InputDecoration(
                                  labelText: 'Date',
                                  prefixIcon: Icon(Icons.date_range)),
                              child: Text(_date == null
                                  ? 'Select date'
                                  : '${_date!.day}/${_date!.month}/${_date!.year}'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        DropdownButton<int>(
                          value: _passengers,
                          items: List.generate(6, (i) => i + 1)
                              .map((v) =>
                                  DropdownMenuItem(value: v, child: Text('$v')))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _passengers = v ?? 1),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _performSearch,
                            icon: const Icon(Icons.search),
                            label: const Text('Search'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickChip('Lagos → Abeokuta'),
                _buildQuickChip('Abuja → Kaduna'),
                _buildQuickChip('Ibadan → Lagos'),
                _buildQuickChip('Port Harcourt → Enugu'),
              ],
            ),
            const SizedBox(height: 16),
            if (_searching) ...[
              const Center(
                  child: Padding(
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator())),
            ] else if (_results.isEmpty) ...[
              const SizedBox(height: 24),
              const Center(
                  child: Text(
                      'No results yet — enter origin and destination and tap Search.')),
            ] else ...[
              Text('Results (${_results.length})',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: _results.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final item = _results[i];
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      leading: CircleAvatar(child: Text(item['driver'][0])),
                      title: Text('${item['driver']} — ${item['price']}',
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(
                          'Departs: ${item['depart']} • ${item['duration']} • Seats: ${item['seats']}'),
                      trailing: ElevatedButton(
                        onPressed: () {},
                        child: const Text('Book'),
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildQuickChip(String text) {
    return ActionChip(
      label: Text(text),
      onPressed: () {
        final parts = text.split('→').map((s) => s.trim()).toList();
        if (parts.length == 2) {
          setState(() {
            _fromController.text = parts[0];
            _toController.text = parts[1];
          });
        }
      },
    );
  }
}
