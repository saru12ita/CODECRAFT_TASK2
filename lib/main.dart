import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_timezone/flutter_native_timezone.dart';
import 'package:task2/Widgets/home_screen.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize timezone database
  tz.initializeTimeZones();

  // Detect timezone safely
  String tzName;
  if (kIsWeb) {
    // Fallback for web since flutter_native_timezone doesn't work there
    tzName = "Asia/Kathmandu";
  } else {
    tzName = await FlutterNativeTimezone.getLocalTimezone();
    if (tzName == "Asia/Katmandu") {
      tzName = "Asia/Kathmandu"; // fix deprecated spelling
    }
  }

  final location = tz.getLocation(tzName);
  tz.setLocalLocation(location);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'World Clock',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}
