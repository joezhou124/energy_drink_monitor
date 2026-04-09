import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/drink_entry.dart';

class TrackerHomePage extends StatefulWidget {
  const TrackerHomePage({super.key});

  @override
  State<TrackerHomePage> createState() => _TrackerHomePageState();
}

class _TrackerHomePageState extends State<TrackerHomePage> {
  final List<DrinkEntry> _intakeHistory = [];
  final int _dailyLimitMg = 400; // FDA recommended daily limit

  // Calculate the total caffeine from the history list
  int get _totalCaffeineToday {
    return _intakeHistory.fold(0, (sum, item) => sum + item.caffeineMg);
  }

  void _addDrink(String name, int caffeine) {
    setState(() {
      _intakeHistory.insert(
        0,
        DrinkEntry(
          name: name,
          caffeineMg: caffeine,
          timestamp: DateTime.now(),
        ),
      );
    });
  }

  void _showAddDrinkDialog() {
    final nameController = TextEditingController();
    final caffeineController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Log Energy Drink'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Drink Name (e.g., Red Bull)',
                  prefixIcon: Icon(Icons.local_cafe),
                ),
                textCapitalization: TextCapitalization.words,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: caffeineController,
                decoration: const InputDecoration(
                  labelText: 'Caffeine (mg)',
                  prefixIcon: Icon(Icons.bolt),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final name = nameController.text.trim();
                final caffeine = int.tryParse(caffeineController.text) ?? 0;
                
                if (name.isNotEmpty && caffeine > 0) {
                  _addDrink(name, caffeine);
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double progress = (_totalCaffeineToday / _dailyLimitMg).clamp(0.0, 1.0);
    final bool isOverLimit = _totalCaffeineToday > _dailyLimitMg;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Intake Monitor'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Dashboard Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const Text(
                      'Caffeine Today',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 24),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 140,
                          width: 140,
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 12,
                            backgroundColor: Colors.grey[800],
                            color: isOverLimit ? Colors.redAccent : Colors.amberAccent,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$_totalCaffeineToday',
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text('mg', style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      isOverLimit 
                          ? '⚠️ Over daily limit!' 
                          : '${_dailyLimitMg - _totalCaffeineToday} mg remaining',
                      style: TextStyle(
                        color: isOverLimit ? Colors.redAccent : Colors.grey[400],
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // History List
            const Text(
              'Today\'s History',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _intakeHistory.isEmpty
                  ? Center(
                      child: Text(
                        'No drinks logged today.\nTap + to add one!',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey[500]),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _intakeHistory.length,
                      itemBuilder: (context, index) {
                        final entry = _intakeHistory[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.amber.withValues(alpha: 0.2),
                              child: const Icon(Icons.bolt, color: Colors.amber),
                            ),
                            title: Text(entry.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                            subtitle: Text(DateFormat.jm().format(entry.timestamp)),
                            trailing: Text(
                              '${entry.caffeineMg} mg',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDrinkDialog,
        icon: const Icon(Icons.add),
        label: const Text('Log Drink'),
      ),
    );
  }
}