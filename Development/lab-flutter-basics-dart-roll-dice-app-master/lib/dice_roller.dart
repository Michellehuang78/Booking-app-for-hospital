import 'dart:math';
import 'package:flutter/material.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key, required this.onGameResult});

  // Callback: true = win, false = lose, null = reset/playing
  final void Function(bool? result) onGameResult;

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  static const int maxChances = 5;
  static const int goalScore = 20;

  int currentDiceRoll = 1;
  List<int?> rollHistory = List.filled(5, null);
  int chancesUsed = 0;
  bool roundOver = false;

  int get totalScore =>
      rollHistory.fold(0, (sum, val) => sum + (val ?? 0));

  bool get isWin => roundOver && totalScore >= goalScore;

  void rollDice() {
    if (roundOver) {
      // Reset for next round
      setState(() {
        currentDiceRoll = 1;
        rollHistory = List.filled(5, null);
        chancesUsed = 0;
        roundOver = false;
      });
      widget.onGameResult(null);
      return;
    }

    if (chancesUsed >= maxChances) return;

    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
      rollHistory[chancesUsed] = currentDiceRoll;
      chancesUsed++;
      if (chancesUsed >= maxChances) {
        roundOver = true;
      }
    });

    if (roundOver) {
      widget.onGameResult(isWin);
    }
  }

  @override
  Widget build(BuildContext context) {
    final chancesLeft = maxChances - chancesUsed;
    final progress = (totalScore / goalScore).clamp(0.0, 1.0);

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Dice Image ──
          Image.asset(
            'assets/images/dice-$currentDiceRoll.png',
            width: 200,
          ),
          const SizedBox(height: 20),

          // ── Round History (shows "--" before each roll) ──
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(maxChances, (i) {
              final val = rollHistory[i];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: val != null
                      ? Colors.white.withValues(alpha: 0.25)
                      : Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.4),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    val != null ? '$val' : '--',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),

          // ── Chances Left ──
          Text(
            'Chance left: $chancesLeft',
            style: const TextStyle(color: Colors.white, fontSize: 20),
          ),
          const SizedBox(height: 6),

          // ── Total Score ──
          Text(
            'Your score: $totalScore/$goalScore',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          // ── Progress Bar ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progress to goal',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      '${(progress * 100).toInt()}%',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 14,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      progress >= 1.0 ? Colors.greenAccent : Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ── Win / Lose Message ──
          if (roundOver)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                isWin ? '🎉 You win!' : '😢 You lose',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),

          // ── Roll Dice / Play Again Button ──
          TextButton(
            onPressed: rollDice,
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontSize: 28),
            ),
            child: Text(
              roundOver ? 'Play again' : 'Roll Dice',
              style: const TextStyle(color: Colors.white, fontSize: 28),
            ),
          ),
        ],
      ),
    );
  }
}