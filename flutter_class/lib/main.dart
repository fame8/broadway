import 'package:flutter/material.dart';

void main() {
  runApp(const DestinyApp());
}

class DestinyApp extends StatelessWidget {
  const DestinyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: DestinyPage());
  }
}

class DestinyPage extends StatefulWidget {
  const DestinyPage({super.key});

  @override
  State<DestinyPage> createState() => _DestinyPageState();
}

class _DestinyPageState extends State<DestinyPage> {
  int storyNumber = 0;

  List<String> stories = [
    "You wake up in a dark forest. Two paths appear ahead.",
    "You take the left path and find a river.",
    "You take the right path and meet a stranger.",
    "You swim across the river and find treasure. THE END.",
    "You walk away safely and return home. THE END.",
    "The stranger gives you magical powers. THE END.",
    "The stranger attacks you. GAME OVER.",
  ];

  void chooseOption(int choice) {
    setState(() {
      if (storyNumber == 0) {
        if (choice == 1) {
          storyNumber = 1;
        } else {
          storyNumber = 2;
        }
      } else if (storyNumber == 1) {
        if (choice == 1) {
          storyNumber = 3;
        } else {
          storyNumber = 4;
        }
      } else if (storyNumber == 2) {
        if (choice == 1) {
          storyNumber = 5;
        } else {
          storyNumber = 6;
        }
      } else {
        // Restart game
        storyNumber = 0;
      }
    });
  }

  String getButton1Text() {
    if (storyNumber == 0) {
      return "Take Left Path";
    } else if (storyNumber == 1) {
      return "Swim Across";
    } else if (storyNumber == 2) {
      return "Talk to Stranger";
    } else {
      return "Restart";
    }
  }

  String getButton2Text() {
    if (storyNumber == 0) {
      return "Take Right Path";
    } else if (storyNumber == 1) {
      return "Walk Away";
    } else if (storyNumber == 2) {
      return "Run Away";
    } else {
      return "";
    }
  }

  bool showSecondButton() {
    return storyNumber == 0 || storyNumber == 1 || storyNumber == 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Choose Your Destiny"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              stories[storyNumber],
              style: const TextStyle(fontSize: 24, color: Colors.white),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
                chooseOption(1);
              },
              child: Text(getButton1Text()),
            ),

            const SizedBox(height: 20),

            if (showSecondButton())
              ElevatedButton(
                onPressed: () {
                  chooseOption(2);
                },
                child: Text(getButton2Text()),
              ),
          ],
        ),
      ),
    );
  }
}
// import 'package:flutter_class/destiny_service.dart';
// import 'package:flutter/material.dart';

// class DistinyScreen extends StatefulWidget {
//   const DistinyScreen({super.key});

//   @override
//   State<DistinyScreen> createState() => _DistinyScreenState();
// }

// class _DistinyScreenState extends State<DistinyScreen> {
//   DistinyService service = DistinyService();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Distiny")),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             // crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 padding: EdgeInsets.all(12),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(24),
//                   border: Border.all(),
//                   boxShadow: [BoxShadow(spreadRadius: 1, offset: Offset(2, 2))],
//                   gradient: LinearGradient(
//                     colors: [Colors.white, Colors.orange, Colors.grey],
//                   ),
//                 ),
//                 child: Text(
//                   service.getStory(),
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
//                 ),
//               ),

//               SizedBox(height: 60),
//               // OutlinedButton(
//               //   onPressed: () {
//               //     setState(() {
//               //       service.getNextStory(1);
//               //     });
//               //   },
//               //   child: Text(
//               //     service.getChoice1(),
//               //     style: TextStyle(fontSize: 18),
//               //   ),
//               // ),
//               GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     service.getNextStory(1);
//                   });
//                 },
//                 child: Container(
//                   padding: EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.blue,
//                     border: Border.all(),
//                     borderRadius: BorderRadius.circular(24),
//                   ),
//                   child: Text(
//                     service.getChoice1(),
//                     style: TextStyle(fontSize: 18, color: Colors.white),
//                   ),
//                 ),
//               ),
//               OutlinedButton(
//                 style: OutlinedButton.styleFrom(backgroundColor: Colors.purple),
//                 onPressed: () {
//                   setState(() {
//                     service.getNextStory(2);
//                   });
//                 },
//                 child: Text(
//                   service.getChoice2(),
//                   style: TextStyle(fontSize: 18, color: Colors.white),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
