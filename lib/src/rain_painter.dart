import 'package:flutter/material.dart';
import 'package:rain/src/drop.dart';

class RainPainter extends CustomPainter {
  List<Drop> drops = [];
  Size windowSize;
  double value;
  RainPainter({
    required this.windowSize,
    required this.drops,
    required this.value,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (Drop drop in drops) {
      final paint = Paint()
        ..color = drop.color
        ..strokeWidth = 0.1
        ..style = PaintingStyle.fill;

      // Update position based on velocity
      if (drop.position.dy + drop.velocityY > windowSize.height) {
        drop.position = Offset(drop.position.dx, 10);
      } else {
        drop.position = Offset(
          drop.position.dx + drop.velocityX,
          drop.position.dy + drop.velocityY,
        );
      }
      canvas.drawCircle(drop.position, drop.size.width / 2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
