import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rain/src/drop.dart';
import 'package:rain/src/helper.dart';
import 'package:rain/src/rain_painter.dart';
import 'package:rain/src/sky_background.dart';

void main() {
  runApp(const RainAnimationApp());
}

class RainAnimationApp extends StatelessWidget {
  static const String title = 'Rain Animation';
  const RainAnimationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: getMaterialColor(Colors.white),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: RainAnimation(title: title),
    );
  }
}

// ignore: must_be_immutable
class RainAnimation extends StatefulWidget {
  String title = '';
  List<Map<String, dynamic>> planets = [];
  Map<String, dynamic> settings = {};

  RainAnimation({super.key, required this.title});

  @override
  State<RainAnimation> createState() => _RainAnimationState();
}

class _RainAnimationState extends State<RainAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  // late Animation<double> _rainAnimation;

  Future<void> _loadSettings() async {
    String pathPrefix = '';
    if (kIsWeb) {
      pathPrefix = '';
    } else {
      pathPrefix = 'assets/';
    }

    String jsonData = await rootBundle.loadString(
      '${pathPrefix}settings/settings.json',
    );
    widget.settings = json.decode(jsonData)['settings'];
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadSettings(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(
              backgroundColor: Colors.blue,
              strokeWidth: 5,
            ),
          );
        }
        if (snapshot.connectionState == ConnectionState.done) {
          List<Drop> drops = [];
          for (int i = 0; i < widget.settings['dropCount']; i++) {
            drops.add(
              Drop(
                windowSize: MediaQuery.of(context).size,
                settings: widget.settings,
              ),
            );
          }

          widget.title = widget.settings['title'];

          _controller = AnimationController(
            duration: Duration(seconds: widget.settings['animationDuration']),
            vsync: this,
          )..repeat(reverse: false);

          // _rainAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);
          return Scaffold(
            backgroundColor: complimentaryColor(
              colorFromString(widget.settings['backgroundColor']),
            ),
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                widget.title,
                style: TextStyle(
                  fontFamily: widget.settings['font'],
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: complimentaryColor(
                    colorFromString(widget.settings['backgroundColor']),
                  ),
                ),
              ),
              backgroundColor: Colors.white,
              elevation: 0,
            ),
            body: Stack(
              alignment: Alignment.center,
              children: [
                SkyBackground(
                  windowSize: MediaQuery.of(context).size.height,
                  settings: widget.settings,
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: RainPainter(
                        windowSize: MediaQuery.of(context).size,
                        drops: drops,
                        value: _controller.value,
                      ),
                      child: Container(),
                    );
                  },
                ),
              ],
            ),
          );
        } else {
          return const Center(
            child: Text(
              'Something went wrong!',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.red,
              ),
            ),
          );
        }
      },
    );
  }
}
