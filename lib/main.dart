import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}


class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {

  var currentDiceRoll = 1;

  void rollDice() {
    setState(() {
 
      currentDiceRoll = Random().nextInt(6) + 1;
      print('Rolling dice: $currentDiceRoll');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.white, Colors.blue, Colors.green],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                
                Image.asset(
                  'dice$currentDiceRoll.png',
                  width: 200,
                ),
                const SizedBox(height: 20),
               
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: rollDice,
                  child: const Text("Roll the Dice"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}