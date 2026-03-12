import 'dart:math';
import 'package:flutter/material.dart';
import 'styled_text.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key, required this.onGameResult});

  final void Function(bool?) onGameResult;

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {

  var currentDiceRoll = 2;

  int score = 0;
  int chancesLeft = 5;

  List<int?> history = [null, null, null, null, null];

  bool gameFinished = false;

  void rollDice() {

    setState(() {

      // restart game
      if (gameFinished) {
        score = 0;
        chancesLeft = 5;
        history = [null, null, null, null, null];
        gameFinished = false;
        widget.onGameResult(null);
        return;
      }

      if (chancesLeft > 0) {

        currentDiceRoll = randomizer.nextInt(6) + 1;

        int index = 5 - chancesLeft;
        history[index] = currentDiceRoll;

        score += currentDiceRoll;

        chancesLeft--;

        if (chancesLeft == 0) {

          gameFinished = true;

          if (score >= 20) {
            widget.onGameResult(true);
          } else {
            widget.onGameResult(false);
          }

        }

      }

    });

  }

  @override
  Widget build(context) {

    double progress = score / 20;
    if (progress > 1) progress = 1;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Image.asset(
          'assets/images/dice-$currentDiceRoll.png',
          width: 200,
        ),

        const SizedBox(height: 20),

        // dice history
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: history.map((value) {

            return Padding(
              padding: const EdgeInsets.all(6),
              child: StyledText(
                value == null ? "--" : value.toString(),
              ),
            );

          }).toList(),
        ),

        const SizedBox(height: 10),

        StyledText("Chance left: $chancesLeft"),

        const SizedBox(height: 6),

        StyledText("Your score: $score / 20"),

        const SizedBox(height: 20),

        SizedBox(
          width: 220,
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white30,
            color: Colors.greenAccent,
          ),
        ),

        const SizedBox(height: 20),

        if (gameFinished)
          StyledText(score >= 20 ? "You win!" : "You lose"),

        const SizedBox(height: 10),

        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 28),
          ),
          child: StyledText(
            gameFinished ? "Play again" : "Roll Dice",
          ),
        )

      ],
    );
  }
}