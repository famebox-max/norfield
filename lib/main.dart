import 'package:flutter/material.dart';

void main() => runApp(const FarmLinkApp());

class FarmLinkApp extends StatelessWidget {
  const FarmLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FarmLink Intelligence',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4E6B30)),
      ),
      home: const FarmerDashboard(),
    );
  }
}

/// One farm and its latest sensor readings.
class Farm {
  const Farm({
    required this.name,
    required this.crop,
    required this.moisture,
    required this.temperature,
    required this.humidity,
    this.qualityScore,
  });

  final String name;
  final String crop;
  final int moisture; // %
  final int temperature; // degrees Celsius
  final int humidity; // %
  final int? qualityScore; // null until there are enough readings
}

// Fake sample data. It will come from the API later.
const sampleFarms = [
  Farm(name: 'Mbalmayo plot', crop: 'Maize', moisture: 42, temperature: 26, humidity: 71, qualityScore: 82),
  Farm(name: 'Obala plot', crop: 'Tomato', moisture: 35, temperature: 28, humidity: 64, qualityScore: 67),
  Farm(name: 'Bafia plot', crop: 'Cassava', moisture: 39, temperature: 27, humidity: 69),
];

class FarmerDashboard extends StatelessWidget {
  const FarmerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TrustCard(score: 3.80),
            const SizedBox(height: 16),
            Text('My farms', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: sampleFarms.length,
                itemBuilder: (context, index) => FarmCard(farm: sampleFarms[index]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:  NavigationBar(
        selectedIndex: 0,
        destinations: const[
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.agriculture), label: 'My farms'),
          NavigationDestination(icon: Icon(Icons.storefront), label: 'My listings'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Forecasts'),
          NavigationDestination(icon: Icon(Icons.star), label: 'Trust score'),
        ],
      ),
    );
  }
}

class TrustCard extends StatelessWidget {
  const TrustCard({super.key, required this.score});

  final double score;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      color: scheme.primaryContainer,
      child: ListTile(
        leading: const Icon(Icons.star, size: 32),
        title: const Text('Your trust score'),
        trailing: Text(
          '${score.toStringAsFixed(2)} / 5',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}

class FarmCard extends StatelessWidget {
  const FarmCard({super.key, required this.farm});

  final Farm farm;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(farm.name, style: textTheme.titleMedium),
                  Text(farm.crop),
                  const SizedBox(height: 8),
                  Text('Soil moisture: ${farm.moisture}%'),
                  Text('Temperature: ${farm.temperature} °C'),
                  Text('Humidity: ${farm.humidity}%'),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Column(
              children: [
                Text('${farm.qualityScore ?? '--'}', style: textTheme.headlineMedium),
                const Text('Quality'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}