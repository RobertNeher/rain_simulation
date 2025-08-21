import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:rain/src/helper.dart';

class Drop {
  Size size = Size.zero;
  double velocityX = 0.0;
  double velocityY = 0.0;
  Offset position = Offset.zero;
  Color color = randomColor();
  double mass = 0.0;

  Drop({
    Key? key,
    Size windowSize = Size.zero,
    Map<String, dynamic> settings = const {},
  }) {
    size = Size(randomDoubleFromRange(3, 10), randomDoubleFromRange(3, 10));
    position = Offset(
      randomDoubleFromRange(0, windowSize.width),
      0, //randomDoubleFromRange(0, windowSize.height),
    );

    velocityX = 0; //randomDoubleFromRange(0.0, 5.0);
    velocityY = randomDoubleFromRange(0.0, 5.0);

    color = randomColorFromRange(20, 100, 0, 10, 0, 10, 10, 230);
    mass = 4 / 3 * math.pi * math.pow(size.width / 2, 3) / math.pow(10, 3);
  }
}
