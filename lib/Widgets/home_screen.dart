import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task2/Widgets/analog_clock.dart';
import 'package:task2/Widgets/city_tile.dart';
import 'package:task2/Widgets/models/city_model.dart';
import 'package:timezone/timezone.dart' as tz;
import '../widgets/analog_clock.dart' hide AnalogClock;
import '../widgets/city_tile.dart' hide CityTile;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<City> cities = [
    City(name: "Kathmandu", timezone: "Asia/Kathmandu"),
    City(name: "London", timezone: "Europe/London"),
    City(name: "New York", timezone: "America/New_York"),
    City(name: "Tokyo", timezone: "Asia/Tokyo"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("World Clock")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text("Current Location", style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  SizedBox(height: 200, child: AnalogClock(location: tz.local)),
                  const SizedBox(height: 16),
                  Text(DateFormat.yMMMMEEEEd().format(DateTime.now())),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text("World Cities", style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          Column(
            children: cities
                .map((city) => CityTile(city: city))
                .toList(),
          )
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.access_time), label: "Clock"),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: "Alarm"),
          BottomNavigationBarItem(icon: Icon(Icons.timer), label: "Timer"),
        ],
      ),
    );
  }
}
