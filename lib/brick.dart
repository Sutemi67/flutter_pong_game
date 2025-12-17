import 'package:flutter/material.dart';

class MyBrick extends StatelessWidget {
  final double x;
  final double y;
  final double brickWidth;
  final bool isEnemy;
  final double brickHeight;

  const MyBrick({
    super.key,
    required this.x,
    required this.y,
    required this.brickWidth,
    required this.isEnemy,
    required this.brickHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: isEnemy
          ? Alignment((2 * x + brickWidth) / (2 - brickWidth), y)
          : Alignment((2 * x + brickWidth) / (2 - brickWidth), y),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: isEnemy ? Colors.deepPurple : Colors.pink,
        ),
        height: brickHeight,
        width: MediaQuery.of(context).size.width * brickWidth / 2,
      ),
    );
  }
}
