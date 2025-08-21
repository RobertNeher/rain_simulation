import 'dart:math';
import 'package:flutter/material.dart';

// colorString is expected in following format:
// '#<red in hex><green in hex><blue in hex>', eg. '#262626'
Color colorFromString(String colorString) {
  String color = '0xff${colorString.substring(1)}';
  return Color(int.parse(color));
}

extension ColorToString on Color {
  /// Prefixes a hash sign if [leadingHashSign] is set to `true` (default is `true`).
  String toHex({bool leadingHashSign = true}) =>
      '${leadingHashSign ? '#' : ''}'
      '${(255 * a).round().toRadixString(16).padLeft(2, '0')}'
      '${(255 * r).round().toRadixString(16).padLeft(2, '0')}'
      '${(255 * g).round().toRadixString(16).padLeft(2, '0')}'
      '${(255 * b).round().toRadixString(16).padLeft(2, '0')}';
  String toComplimentaryHex({bool leadingHashSign = true}) =>
      '${leadingHashSign ? '#' : ''}'
      '${(255 * a).round().toRadixString(16).padLeft(2, '0')}'
      '${(255 * (1 - r)).round().toRadixString(16).padLeft(2, '0')}'
      '${(255 * (1 - g)).round().toRadixString(16).padLeft(2, '0')}'
      '${(255 * (1 - b)).round().toRadixString(16).padLeft(2, '0')}';
  String toInt() =>
      '(${(255 * a).round().toString()}, '
      '${(255 * r).round().toString()}, '
      '${(255 * g).round().toString()}, '
      '${(255 * b).round().toString()})';
  String toComplimentaryInt() =>
      '(${(255 * a).round().toString()}, '
      '${(255 * (1 - r)).round().toString()}, '
      '${(255 * (1 - g)).round().toString()}, '
      '${(255 * (1 - b)).round().toString()})';
}

Color complimentaryColor(Color color) {
  return Color.fromARGB(
    (255 * color.a).round(),
    (255 * (1 - color.r)).round(),
    (255 * (1 - color.g)).round(),
    (255 * (1 - color.b)).round(),
  );
}

Color randomColor() {
  return Color.fromARGB(
    255,
    Random().nextInt(255),
    Random().nextInt(255),
    Random().nextInt(255),
  );
}

Color randomColorFromRange(
  int minAlpha,
  int maxAlpha,
  int minRed,
  int maxRed,
  int minGreen,
  int maxGreen,
  int minBlue,
  int maxBlue,
) {
  return Color.fromARGB(
    Random().nextInt(maxAlpha - minAlpha) + minAlpha,
    Random().nextInt(maxRed - minRed) + minRed,
    Random().nextInt(maxGreen - minGreen) + minGreen,
    Random().nextInt(maxBlue - minBlue) + minBlue,
  );
}

int randomIntFromRange(int min, int max) {
  return Random().nextInt(max.round() - min.round()) + min.round();
}

double randomDoubleFromRange(double min, double max) {
  return Random().nextDouble() * (max - min) + min;
}

MaterialColor getMaterialColor(Color color) {
  final int red = color.r.round();
  final int green = color.g.round();
  final int blue = color.b.round();

  final Map<int, Color> shades = {
    50: Color.fromRGBO(red, green, blue, .1),
    100: Color.fromRGBO(red, green, blue, .2),
    200: Color.fromRGBO(red, green, blue, .3),
    300: Color.fromRGBO(red, green, blue, .4),
    400: Color.fromRGBO(red, green, blue, .5),
    500: Color.fromRGBO(red, green, blue, .6),
    600: Color.fromRGBO(red, green, blue, .7),
    700: Color.fromRGBO(red, green, blue, .8),
    800: Color.fromRGBO(red, green, blue, .9),
    900: Color.fromRGBO(red, green, blue, 1),
  };

  return MaterialColor(color.toARGB32(), shades);
}
