import 'package:aspen/screens/screen2.dart';
import 'package:aspen/screens/screen3.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: double.infinity,
            child: Image.asset('assets/images/mountain.jpg', fit: BoxFit.fill),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 93),
                    child: Text(
                      'ASPEN',
                      style: GoogleFonts.sunshiney(
                        fontSize: 116,
                        color: Colors.white,
                        shadows: [Shadow(color: Colors.black, blurRadius: 100)],
                      ),
                    ),
                  ),
                  Spacer(),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 30, bottom: 30),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Plan your\n',
                              style: TextStyle(fontSize: 25),
                            ),
                            TextSpan(
                              text: 'Luxurious \nVacation',
                              style: TextStyle(fontSize: 40),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  AnimatedGradientButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AnimatedGradientButton extends StatefulWidget {
  const AnimatedGradientButton({super.key});

  @override
  State<AnimatedGradientButton> createState() => _AnimatedGradientButtonState();
}

class _AnimatedGradientButtonState extends State<AnimatedGradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final List<Color> colors = [Colors.red, Colors.green, Colors.blue];

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: Duration(seconds: 3))
      ..repeat();
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  LinearGradient _buildGradient() {
    // Create a moving gradient
    final double shift = _animation.value * 2 * pi;
    return LinearGradient(
      colors: colors,
      stops: [0.0, 0.5, 1.0],
      begin: Alignment(-1 + sin(shift), -1 + cos(shift)),
      end: Alignment(1 + sin(shift), 1 + cos(shift)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50),
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Container(
            width: 320,
            height: 55,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: _buildGradient(),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Screen2()),
                  );
                },
                child: Center(
                  child: Text(
                    'Explore',
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
