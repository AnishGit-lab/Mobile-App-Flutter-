
import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int images1 = 1;
  int images2 = 1;

  int score1 = 0;
  int score2 = 0;

  String winner = '?';
  bool gameStatus = false;
  int round = 0;
  bool player = false;

  final Random random = Random();

  void rollDice(int diceNum) {
    setState(() {
      if (diceNum == 1) {
        images1 = random.nextInt(6) + 1;
      } else {
        images2 = random.nextInt(6) + 1;
      }
    });
  }

  void startGame() {
    setState(() {
      images1 = 1;
      images2 = 1;
      score1 = 0;
      score2 = 0;
      round = 0;
      player = false;
      winner = '?';
      gameStatus = true;
    });
  }

  void stopGame() {
    setState(() {
      gameStatus = false;
    });
  }

  void playPlayer1() {
    if (gameStatus && !player && round < 3) {
      rollDice(1);

      setState(() {
        player = true;
      });
    }
  }

  void playPlayer2() {
    if (gameStatus && player && round < 3) {
      rollDice(2);

      setState(() {
        if (images1 > images2) {
          score1++;
        } else if (images2 > images1) {
          score2++;
        }

        round++;
        player = false;

        if (round == 3) {
          if (score1 > score2) {
            winner = 'Player 1';
          } else if (score2 > score1) {
            winner = 'Player 2';
          } else {
            winner = 'Draw';
          }

          gameStatus = false;
        }
      });
    }
  }

  Widget diceButton({
    required int imageNumber,
    required VoidCallback onPressed,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: TextButton(
          onPressed: onPressed,
          child: Image.asset(
            'lib/Images/dice$imageNumber.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor:
            const Color.fromARGB(255, 228, 152, 122),

        appBar: AppBar(
          title: const Text(
            'Dice Game',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 235, 12, 160),
            ),
          ),
          centerTitle: true,
          backgroundColor:
              const Color.fromARGB(255, 189, 219, 134),
          elevation: 5,
          shadowColor: Colors.black,
        ),

        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 30),

                Text(
                  'Winner: $winner',
                  style: const TextStyle(
                    fontSize: 30,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: const [
                    Expanded(
                      child: Text(
                        'Player 1',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Player 2',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    diceButton(
                      imageNumber: images1,
                      onPressed: playPlayer1,
                    ),
                    diceButton(
                      imageNumber: images2,
                      onPressed: playPlayer2,
                    ),
                  ],
                ),

                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '$score1',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        '$score2',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Text(
                  'Round: $round / 3',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  !gameStatus
                      ? 'Press Start to play'
                      : player
                          ? 'Player 2: Roll your dice'
                          : 'Player 1: Roll your dice',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 25),

                TextButton(
                  onPressed: gameStatus ? stopGame : startGame,
                  child: Container(
                    width: 120,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: gameStatus
                          ? Colors.red
                          : Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      gameStatus ? 'Stop' : 'Start',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 23,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
