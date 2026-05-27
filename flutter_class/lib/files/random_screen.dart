import 'package:flutter_class/utils/services.dart';
import 'package:flutter/material.dart';

class RandomScreen extends StatefulWidget {
  const RandomScreen({super.key});

  @override
  State<RandomScreen> createState() => _RandomScreenState();
}

class _RandomScreenState extends State<RandomScreen> {
  Services services = Services();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dice Game")),
      body: Center(
        child: Column(
          children: [
            // Text("$number"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      services.randomNumberGeneratorForLeft();
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    // padding: EdgeInsets.all(12),
                    child: Image.asset(
                      'assets/images/dice${services.leftDice}.png',
                      height: 100,
                    ),
                  ),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      services.randomNumberGeneratorForRight();
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    // padding: EdgeInsets.all(12),
                    child: Image.asset(
                      'assets/images/dice${services.rightDice}.png',
                      height: 100,
                    ),
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                if (services.clickCount > 5) {
                  services.clickCount = 0;
                } else {
                  services.increaseClickCount();
                }

                setState(() {
                  services.randomNumberGenerator();
                });
              },
              child: Text("Generate"),
            ),
            Text(services.result),
          ],
        ),
      ),
    );
  }
}
