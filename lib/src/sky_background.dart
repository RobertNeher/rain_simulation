import 'package:flutter/material.dart';
import 'package:rain/src/helper.dart';

class SkyBackground extends StatelessWidget {
  final double windowSize;
  final Map<String, dynamic> settings;

  const SkyBackground({
    super.key,
    required this.windowSize,
    required this.settings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: windowSize,
      height: windowSize,
      color: colorFromString(settings['backgroundColor']),
    );
  }
}
