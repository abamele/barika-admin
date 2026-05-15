import 'package:flutter/material.dart';
import 'package:flutter_analog_clock/flutter_analog_clock.dart';

class TestClock extends StatefulWidget {
  const TestClock({super.key});

  @override
  State<TestClock> createState() => _TestClockState();
}

class _TestClockState extends State<TestClock> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: AnalogClock(),
    );
  }
}
