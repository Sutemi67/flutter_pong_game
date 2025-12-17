import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';

class MyBall extends StatelessWidget {
  final double x;
  final double y;
  final bool isGameStarted;

  const MyBall({
    super.key,
    required this.x,
    required this.y,
    required this.isGameStarted,
  });

  @override
  Widget build(BuildContext context) {
    return isGameStarted
        ? Container(
            alignment: Alignment(x, y),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              width: 20,
              height: 20,
            ),
          )
        : Container(
            alignment: Alignment(x, y),
            child: AvatarGlow(
              duration: const Duration(seconds: 3),
              glowRadiusFactor: 5.0,
              child: Material(
                elevation: 5,
                shape: CircleBorder(),
                child: CircleAvatar(
                  backgroundColor: Colors.grey[600],
                  radius: 20,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
            ),
          );
  }
}
