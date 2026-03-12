import 'package:flutter/material.dart';
import 'dice_roller.dart';

const startAlignment = Alignment.topLeft;
const endAlignment = Alignment.bottomRight;

class GradientContainer extends StatefulWidget {
  const GradientContainer(this.color1, this.color2, {super.key});

  const GradientContainer.purple({super.key})
      : color1 = Colors.deepPurple,
        color2 = Colors.indigo;

  final Color color1;
  final Color color2;

  @override
  State<GradientContainer> createState() {
    return _GradientContainerState();
  }
}

class _GradientContainerState extends State<GradientContainer> {

  bool? result;

  void updateResult(bool? gameResult) {
    setState(() {
      result = gameResult;
    });
  }

  @override
  Widget build(context) {

    Color c1 = widget.color1;
    Color c2 = widget.color2;

    if (result == true) {
      c1 = Colors.green;
      c2 = Colors.greenAccent;
    } else if (result == false) {
      c1 = Colors.red;
      c2 = Colors.redAccent;
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [c1, c2],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        child: DiceRoller(onGameResult: updateResult),
      ),
    );
  }
}