import 'package:flutter/material.dart';


class onBoardind extends StatelessWidget {
  const onBoardind({super.key});

  @override
  Widget build(BuildContext context) {
 

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background image

          // Centered logo
          Center(
            child: Image.asset(
              'assets/icons/logo.png',
              width: 200,
              height: 200,
            ),
          ),

          // SlideAction with bouncy entry using TweenAnimationBuilder
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 2000),
                curve: Curves.elasticOut, // Bouncy effect
                tween: Tween<double>(begin: 0.0, end: 1.0),
                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Text('hello')
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
