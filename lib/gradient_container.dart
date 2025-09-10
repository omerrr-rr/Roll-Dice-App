import 'package:first_app/dice_roller.dart';
import 'package:flutter/material.dart';

var startAlignment = Alignment.topLeft;
var endAlignment = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  const GradientContainer(Color color, {super.key});

  void rollDice() {}
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color.fromARGB(255, 124, 77, 253), Colors.pinkAccent],
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(child: DiceRoler()),
    );
  }
}
