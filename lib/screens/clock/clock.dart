import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

class Clock extends StatefulWidget {
  const Clock({super.key});

  @override
  State<Clock> createState() => _ClockState();
}

class _ClockState extends State<Clock> {
  double minutesAngle = 0;
  double secondsAngle = 0;
  double hoursAngle = 0;
  late Timer timer;

  @override
  void initState() {
    timer = Timer.periodic(Duration(microseconds: 500), (timer) {
      final now = DateTime.now();
      setState(() {
        secondsAngle = (pi / 30) * now.second;
        minutesAngle = (pi / 30) * now.minute;
        hoursAngle = (pi / 6 * now.hour) + (pi / 45 * minutesAngle);
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Container(
          //Clock
          child: Stack(
            children: [
              //Image.asset("assets/clock3.png"),
              //Seconds
              Transform.rotate(
                child: Container(
                  width: 2,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment(0, -0.35),
                ),
                angle: secondsAngle,
              ),
              //Minutes
              Transform.rotate(
                child: Container(
                  width: 5,
                  height: 95,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment(0, -0.35),
                ),
                angle: minutesAngle,
              ),
              //Hours
              Transform.rotate(
                child: Container(
                  width: 7,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.pink,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment(0, -0.2),
                ),
                angle: hoursAngle,
              ),
              //Dot
              Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                ),
                alignment: Alignment(0, 0),
              ),
            ],
          ),
          height: 270,
          width: 270,
          decoration: BoxDecoration(
              border: Border.all(color: Colors.black45, width: 8),
              borderRadius: BorderRadius.circular(200)),
        ),
        color: Color(0xFF2D2F41),
        //color: Color.fromARGB(8, 25, 35, 1),
        alignment: Alignment(0, 0),
    );
  }
}
