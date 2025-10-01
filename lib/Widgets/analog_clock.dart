import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:timezone/timezone.dart' as tz;

class AnalogClock extends StatefulWidget {
  final tz.Location location;
  const AnalogClock({super.key, required this.location});

  @override
  State<AnalogClock> createState() => _AnalogClockState();
}

class _AnalogClockState extends State<AnalogClock> {
  late Timer _timer;
  late DateTime _time;

  @override
  void initState() {
    super.initState();
    _time = tz.TZDateTime.now(widget.location);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        _time = tz.TZDateTime.now(widget.location);
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _ClockPainter(time: _time),
      child: Container(),
    );
  }
}

class _ClockPainter extends CustomPainter {
  final DateTime time;
  _ClockPainter({required this.time});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paintCircle = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;
    canvas.drawCircle(center, radius, paintCircle);

    final paintHour = Paint()
      ..color = Colors.black
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    final paintMinute = Paint()
      ..color = Colors.black87
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final paintSecond = Paint()
      ..color = Colors.red
      ..strokeWidth = 2;

    // hour hand
    final hourAngle = (time.hour % 12 + time.minute / 60) * 30 * pi / 180;
    final hourHand = Offset(center.dx + radius * 0.5 * sin(hourAngle),
        center.dy - radius * 0.5 * cos(hourAngle));
    canvas.drawLine(center, hourHand, paintHour);

    // minute hand
    final minAngle = (time.minute + time.second / 60) * 6 * pi / 180;
    final minHand = Offset(center.dx + radius * 0.7 * sin(minAngle),
        center.dy - radius * 0.7 * cos(minAngle));
    canvas.drawLine(center, minHand, paintMinute);

    // second hand
    final secAngle = time.second * 6 * pi / 180;
    final secHand = Offset(center.dx + radius * 0.8 * sin(secAngle),
        center.dy - radius * 0.8 * cos(secAngle));
    canvas.drawLine(center, secHand, paintSecond);
  }

  @override
  bool shouldRepaint(_ClockPainter oldDelegate) => oldDelegate.time != time;
}
