import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_pong_game/ball.dart';
import 'package:flutter_pong_game/brick.dart';
import 'package:flutter_pong_game/coverscreen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

enum Direction { up, down, left, right }

class _HomePageState extends State<HomePage> {
  //player variables
  double playerX = -0.2;
  double brickWidth = 0.4;
  int playerScore = 0;
  double brickHeight = 15;

  //enemy variables
  double enemyX = -0.2;
  int enemyScore = 0;

  //ball variables
  double ballX = 0;
  double ballY = 0;
  var ballYDirection = Direction.down;
  var ballXDirection = Direction.left;

  //game settings
  final focusNode = FocusNode();
  bool gameHasStarted = false;
  double gameSpeed = 0.005;

  void startGame() {
    gameHasStarted = true;
    Timer.periodic(Duration(milliseconds: 10), (timer) {
      //update direction
      updateBallDirection();

      //move ball
      moveBall();

      //move enemy
      moveEnemy();

      //is player dead
      if (isPlayerDead()) {
        timer.cancel();
        enemyScore++;
        resetGame();
      }
      //is enemy dead
      if (isEnemyDead()) {
        timer.cancel();
        playerScore++;
        resetGame();
      }
      gameSpeed += 0.000001;
    });
  }

  void moveEnemy() {
    setState(() {
      enemyX = ballX - brickWidth / 2;
    });
  }

  void resetGame() {
    setState(() {
      gameHasStarted = false;
      ballX = 0;
      ballY = 0;
      playerX = -0.2;
      enemyX = -0.2;
      ballYDirection = Direction.down;
    });
  }

  bool isPlayerDead() {
    if (ballY > 1) return true;
    return false;
  }

  bool isEnemyDead() {
    if (ballY < -1) return true;
    return false;
  }

  void updateBallDirection() {
    //vertical movement
    setState(() {
      if (ballY >= 0.9 && playerX + brickWidth >= ballX && playerX <= ballX) {
        ballYDirection = Direction.up;
      } else if (ballY <= -0.9 &&
          enemyX + brickWidth > ballX &&
          enemyX <= ballX) {
        ballYDirection = Direction.down;
      }
    });

    //horizontal movement
    setState(() {
      if (ballX >= 1) {
        ballXDirection = Direction.left;
      } else if (ballX <= -1) {
        ballXDirection = Direction.right;
      }
    });
  }

  void moveBall() {
    //vertical movement
    setState(() {
      if (ballYDirection == Direction.down) {
        ballY += gameSpeed;
      } else if (ballYDirection == Direction.up) {
        ballY -= gameSpeed;
      }
    });

    //horizontal movement
    setState(() {
      if (ballXDirection == Direction.right) {
        ballX += gameSpeed;
      } else if (ballXDirection == Direction.left) {
        ballX -= gameSpeed;
      }
    });
  }

  void moveLeft() {
    setState(() {
      if (!(playerX <= -1)) playerX -= 0.05;
    });
  }

  void moveRight() {
    setState(() {
      if (!(playerX + brickWidth >= 1)) playerX += 0.05;
    });
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: focusNode,
      autofocus: true,
      onKeyEvent: (value) {
        if (value.logicalKey == LogicalKeyboardKey.arrowLeft) {
          moveLeft();
        } else if (value.logicalKey == LogicalKeyboardKey.arrowRight) {
          moveRight();
        } else if (value.logicalKey == LogicalKeyboardKey.space &&
            gameHasStarted == false) {
          startGame();
        }
      },
      child: GestureDetector(
        onTap: startGame,
        child: Scaffold(
          backgroundColor: Colors.grey[900],
          body: Center(
            child: Stack(
              children: [
                //cover
                CoverScreen(
                  gameHasStarted: gameHasStarted,
                  enemyScore: enemyScore,
                  playerScore: playerScore,
                ),
                //top brick
                MyBrick(
                  x: enemyX,
                  y: -0.9,
                  brickWidth: brickWidth,
                  isEnemy: true,
                  brickHeight: brickHeight,
                ),

                //bottom brick
                MyBrick(
                  x: playerX,
                  y: 0.9,
                  brickWidth: brickWidth,
                  isEnemy: false,
                  brickHeight: brickHeight,
                ),

                //ball
                MyBall(x: ballX, y: ballY, isGameStarted: gameHasStarted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
