// ignore_for_file: avoid_print

import 'dart:math';

class Services {
  int number = 1;
  int leftDice = 1;
  int rightDice = 1;
  String result = '';
  int countLeft = 0;
  int countRight = 0;
  int clickCount = 0;
  void increaseClickCount() {
    clickCount++;
    print(clickCount);
  }

  void randomNumberGeneratorForLeft() {
    leftDice = Random().nextInt(6) + 1;
  }

  void randomNumberGeneratorForRight() {
    rightDice = Random().nextInt(6) + 1;
  }

  void randomNumberGenerator() {
    leftDice = Random().nextInt(6) + 1;
    rightDice = Random().nextInt(6) + 1;
    if (clickCount < 5) {
      countLeft = countLeft + leftDice;
      countRight = countRight + rightDice;
    } else {
      checkResult();
    }
  }

  void checkResult() {
    if (countLeft > countRight) {
      result = "Left Dice Wins";
    } else if (countRight > countLeft) {
      result = "Right Dice Wins";
    } else if (countLeft == countRight) {
      result = "Draw";
    }
  }
}
