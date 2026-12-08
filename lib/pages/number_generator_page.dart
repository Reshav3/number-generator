import 'dart:math';

import 'package:flutter/material.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final Random random = Random();

  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int rounds = 0;

  bool gameOver = false;

  String result = "Choose the Bigger Number";

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Generate two different random numbers from 1 to 100
  void generateNumbers() {
    leftNumber = random.nextInt(100) + 1;

    do {
      rightNumber = random.nextInt(100) + 1;
    } while (leftNumber == rightNumber);
  }

  // Check if the user picked the bigger number
  void checkAnswer(bool chooseLeft) {
    if (gameOver) return;

    // Find out if the number the user tapped is actually bigger
    bool pickedBiggerNumber = chooseLeft
        ? (leftNumber > rightNumber)
        : (rightNumber > leftNumber);

    setState(() {
      rounds++;

      if (pickedBiggerNumber) {
        correct++;
        result = "Correct!";
      } else {
        incorrect++;
        result = "Incorrect!";
      }

      // Stop and show final outcome after 10 rounds
      if (rounds == 10) {
        gameOver = true;

        if (correct > incorrect) {
          result = "You Won!";
        } else if (incorrect > correct) {
          result = "You Lost!";
        } else {
          result = "Draw!";
        }
      } else {
        generateNumbers();
      }
    });
  }

  // Reset the game back to round 0
  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      rounds = 0;
      gameOver = false;
      result = "Choose the Bigger Number";
      generateNumbers();
    });
  }

  // Build each clickable number box
  Widget numberBox(int number, bool isLeft) {
    return Expanded(
      child: GestureDetector(
        onTap: () => checkAnswer(isLeft),
        child: Container(
          height: 100,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            "$number",
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          "Number Generator",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Round: $rounds / 10", style: const TextStyle(fontSize: 16)),

              const SizedBox(height: 35),

              Row(
                children: [
                  numberBox(leftNumber, true),
                  const SizedBox(width: 25),
                  numberBox(rightNumber, false),
                ],
              ),

              const SizedBox(height: 35),

              const Text(
                "Result",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              Text("Correct : $correct", style: const TextStyle(fontSize: 20)),

              const SizedBox(height: 15),

              Text(
                "Incorrect : $incorrect",
                style: const TextStyle(fontSize: 20),
              ),

              const SizedBox(height: 35),

              Text(
                result,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              OutlinedButton(
                onPressed: resetGame,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Colors.black),
                ),
                child: const Text("Reset"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
