import 'package:flutter/material.dart';

class CourierScreen extends StatefulWidget {
  const CourierScreen({super.key});

  @override
  State<CourierScreen> createState() => _CourierScreenState();
}

class _CourierScreenState extends State<CourierScreen> {
  final _pickupController = TextEditingController(text: 'Current location');
  final _dropController = TextEditingController();
  String _packageSize = 'Medium';
  bool _schedule = false;
  double _estimatedFare = 0.0;

  List<Map<String, dynamic>> _couriers = [];

  @override
  void dispose() {
    _pickupController.dispose();
    _dropController.dispose();
    super.dispose();
  }

  void _estimateFare() {
    // Simple mock estimation based on package size and text length as distance proxy
    final base = 4.0;
    final sizeFactor =
        _packageSize == 'Small' ? 1.0 : (_packageSize == 'Medium' ? 1.6 : 2.4);
    final distanceProxy =
        (_dropController.text.isEmpty ? 1 : _dropController.text.length / 8)
            .clamp(0.5, 12.0);
    setState(() {
      _estimatedFare = (base + distanceProxy * 2.0) * sizeFactor;
    });
  }

  void _findCouriers() {
    _estimateFare();
    // Mock a few nearby couriers
    setState(() {
      _couriers = [
        {
          'name': 'Amos',
          'vehicle': 'Motorbike',
          'eta': '3 min',
          'rating': 4.8,
          'price': (_estimatedFare * 0.9).toStringAsFixed(2),
        },
        {
          'name': 'Rita',
          'vehicle': 'Car (Small)',
          'eta': '6 min',
          'rating': 4.9,
          'price': (_estimatedFare * 1.0).toStringAsFixed(2),
        },
        {
          'name': 'Ben',
          'vehicle': 'Van',
          'eta': '9 min',
          'rating': 4.6,
          'price': (_estimatedFare * 1.4).toStringAsFixed(2),
        },
      ];
    });
  }

  void _showBookSheet(Map<String, dynamic> courier) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${courier['name']} • ${courier['vehicle']}',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('ETA ${courier['eta']}',
                      style: const TextStyle(color: Colors.black54)),
                ],
              ),
              const SizedBox(height: 8),
              Text('Fare: \$${courier['price']}',
                  style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 8),
              Text('Pickup: ${_pickupController.text}'),
              const SizedBox(height: 4),
              Text(
                  'Drop: ${_dropController.text.isEmpty ? '—' : _dropController.text}'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Booked with ${courier['name']}.')));
                      },
                      child: const Text('Book Now'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Courier'),
        backgroundColor: primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              if (_couriers.isNotEmpty) _findCouriers();
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Send a package',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              TextField(
                controller: _pickupController,
                decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.my_location), labelText: 'Pickup'),
                onChanged: (_) => _estimateFare(),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _dropController,
                decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.location_on), labelText: 'Drop-off'),
                onChanged: (_) => _estimateFare(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: InputDecorator(
                      decoration:
                          const InputDecoration(labelText: 'Package size'),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ChoiceChip(
                            label: const Text('Small'),
                            selected: _packageSize == 'Small',
                            onSelected: (s) =>
                                setState(() => _packageSize = 'Small'),
                          ),
                          ChoiceChip(
                            label: const Text('Medium'),
                            selected: _packageSize == 'Medium',
                            onSelected: (s) =>
                                setState(() => _packageSize = 'Medium'),
                          ),
                          ChoiceChip(
                            label: const Text('Large'),
                            selected: _packageSize == 'Large',
                            onSelected: (s) =>
                                setState(() => _packageSize = 'Large'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('When'),
                  const SizedBox(width: 12),
                  ChoiceChip(
                    label: const Text('Now'),
                    selected: !_schedule,
                    onSelected: (v) =>
                        setState(() => _schedule = !v ? false : false),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Schedule'),
                    selected: _schedule,
                    onSelected: (v) async {
                      if (v) {
                        final dt = await showDatePicker(
                          context: context,
                          initialDate:
                              DateTime.now().add(const Duration(hours: 1)),
                          firstDate: DateTime.now(),
                          lastDate:
                              DateTime.now().add(const Duration(days: 30)),
                        );
                        if (dt != null) setState(() => _schedule = true);
                      } else {
                        setState(() => _schedule = false);
                      }
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Estimated fare',
                              style: TextStyle(color: Colors.black54)),
                          const SizedBox(height: 6),
                          Text('\$${_estimatedFare.toStringAsFixed(2)}',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: primary)),
                        ],
                      ),
                      ElevatedButton(
                        style:
                            ElevatedButton.styleFrom(backgroundColor: primary),
                        onPressed: _findCouriers,
                        child: const Text('Find couriers'),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Map preview placeholder
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[200]),
                child: const Center(
                    child: Icon(Icons.map, size: 48, color: Colors.black26)),
              ),
              const SizedBox(height: 18),
              const Text('Nearby couriers',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (_couriers.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24.0),
                  child: Column(
                    children: [
                      const Text(
                          'No couriers found yet. Tap "Find couriers" to search nearby drivers.'),
                      const SizedBox(height: 12),
                      ElevatedButton(
                          onPressed: _findCouriers,
                          child: const Text('Find couriers'))
                    ],
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _couriers.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (ctx, i) {
                    final c = _couriers[i];
                    return Card(
                      elevation: 1,
                      child: ListTile(
                        leading: CircleAvatar(child: Text(c['name'][0])),
                        title: Text('${c['name']} • ${c['vehicle']}'),
                        subtitle: Text('Rating ${c['rating']} • ${c['eta']}'),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('\$${c['price']}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: primary,
                                  minimumSize: const Size(80, 34)),
                              onPressed: () => _showBookSheet(c),
                              child: const Text('Select'),
                            )
                          ],
                        ),
                        onTap: () => _showBookSheet(c),
                      ),
                    );
                  },
                ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
