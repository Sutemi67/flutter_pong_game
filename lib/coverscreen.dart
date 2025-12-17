import 'package:flutter/material.dart';

class CoverScreen extends StatelessWidget {
  final bool gameHasStarted;
  final int enemyScore;
  final int playerScore;

  const CoverScreen({
    super.key,
    required this.gameHasStarted,
    required this.enemyScore,
    required this.playerScore,
  });

  @override
  Widget build(BuildContext context) {
    final color = Colors.grey[600];
    final textStyle = TextStyle(color: color, fontSize: 110);

    return gameHasStarted
        ? Stack(
            children: [
              Container(
                alignment: Alignment(0, -0.3),
                child: Text(enemyScore.toString(), style: textStyle),
              ),
              Container(
                alignment: Alignment(0, 0),
                child: Container(
                  height: 1,
                  width: MediaQuery.of(context).size.width / 3,
                  decoration: BoxDecoration(color: color),
                ),
              ),
              Container(
                alignment: Alignment(0, 0.3),
                child: Text(playerScore.toString(), style: textStyle),
              ),
            ],
          )
        : Container(
            alignment: Alignment(0, -0.2),
            child: Text(
              gameHasStarted ? '' : 'tap\nor press space\nto play',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: Colors.white70),
            ),
          );
  }
}
