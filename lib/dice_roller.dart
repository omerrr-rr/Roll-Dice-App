import 'dart:math';
import 'package:flutter/material.dart';

final randomizer = Random();

class DiceRoler extends StatefulWidget {
  const DiceRoler({super.key});
  @override
  State<DiceRoler> createState() {
    return _DiceRolerState();
  }
}

class _DiceRolerState extends State<DiceRoler> {
  var currentDiceRoll = 2;
  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/dice-$currentDiceRoll.png', width: 200),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 186, 139, 228),
            textStyle: TextStyle(fontSize: 24),
            foregroundColor: const Color.fromARGB(255, 91, 44, 106),
          ),

          child: Text('Roll Dice'),
        ),
      ],
    );
  }
}
