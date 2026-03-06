import 'package:flutter/material.dart';
import 'dice_roller.dart';

const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

// Win gradient: green
const winColor1 = Color.fromARGB(255, 10, 100, 40);
const winColor2 = Color.fromARGB(255, 30, 180, 80);

// Lose gradient: red
const loseColor1 = Color.fromARGB(255, 120, 10, 10);
const loseColor2 = Color.fromARGB(255, 200, 40, 40);

// Default gradient: purple
const defaultColor1 = Color.fromARGB(255, 33, 5, 109);
const defaultColor2 = Color.fromARGB(255, 68, 21, 149);

class GradientContainer extends StatefulWidget {
  const GradientContainer(this.color1, this.color2, {super.key});

  const GradientContainer.purple({super.key})
      : color1 = Colors.deepPurple,
        color2 = Colors.indigo;

  final Color color1;
  final Color color2;

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  // GameState: null = playing, true = win, false = lose
  bool? _gameResult;

  void _onGameResult(bool? result) {
    setState(() {
      _gameResult = result;
    });
  }

  Color get _color1 {
    if (_gameResult == true) return winColor1;
    if (_gameResult == false) return loseColor1;
    return widget.color1;
  }

  Color get _color2 {
    if (_gameResult == true) return winColor2;
    if (_gameResult == false) return loseColor2;
    return widget.color2;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [_color1, _color2],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: DiceRoller(onGameResult: _onGameResult),
      ),
    );
  }
}
