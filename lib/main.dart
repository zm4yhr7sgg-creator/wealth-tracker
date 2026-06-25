import 'package:flutter/material.dart';

void main() {
  runApp(const WealthTrackerApp());
}

class WealthTrackerApp extends StatelessWidget {
  const WealthTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wealth Tracker',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101828),
      appBar: AppBar(
        title: const Text('Wealth Tracker'),
        centerTitle: true,
        backgroundColor: const Color(0xFF101828),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Wealth Score', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            const Text('85',
                style: TextStyle(fontSize: 56, fontWeight: FontWeight.bold)),
            const SizedBox(height: 28),
            const Text('Net Worth', style: TextStyle(fontSize: 18)),
            const Text('\$25,000',
                style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold)),
            const SizedBox(height: 28),
            Card(
  child: Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      children: const [
        Text(
          'Financial Freedom Progress',
          style: TextStyle(fontSize: 18),
        ),
        SizedBox(height: 10),
        Text(
          '15%',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ),
),

const SizedBox(height: 20),
            const Text('Next Goal: \$27,000', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            const LinearProgressIndicator(value: 0.93, minHeight: 12),
            const SizedBox(height: 28),
            const Text('Projected Millionaire Age',
                style: TextStyle(fontSize: 18)),
            const Text('45',
                style: TextStyle(fontSize: 52, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
class InfoCard extends StatelessWidget {
  final String title;
  final String value;

  const InfoCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}