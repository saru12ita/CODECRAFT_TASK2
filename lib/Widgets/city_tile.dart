import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:task2/Widgets/models/city_model.dart';
import 'package:timezone/timezone.dart' as tz;


class CityTile extends StatelessWidget {
  final City city;
  const CityTile({super.key, required this.city});

  @override
  Widget build(BuildContext context) {
    final location = tz.getLocation(city.timezone);
    final now = tz.TZDateTime.now(location);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.location_on),
        title: Text(city.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(DateFormat.jm().format(now)),
        trailing: Text(DateFormat.yMMMd().format(now)),
      ),
    );
  }
}
