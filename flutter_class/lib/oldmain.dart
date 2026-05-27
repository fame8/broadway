import 'package:flutter/material.dart';
//import 'package:flutter_class/files/random_screen.dart';
import 'package:flutter_class/my_quiz.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MyQuiz());
  }
}

class ImageModel {
  final String image;
  final String name;
  ImageModel({required this.image, required this.name});
}

List<ImageModel> imageDataHorizontal = [
  ImageModel(
    image:
        'https://media.istockphoto.com/id/517188688/photo/mountain-landscape.jpg?s=612x612&w=0&k=20&c=A63koPKaCyIwQWOTFBRWXj_PwCrR4cEoOw2S9Q7yVl8=',
    name: "Nepal",
  ),
  ImageModel(
    image:
        'https://i0.wp.com/picjumbo.com/wp-content/uploads/beautiful-fall-nature-scenery-free-image.jpeg?w=2210&quality=70',
    name: "China",
  ),
  ImageModel(
    image:
        "https://media.istockphoto.com/id/1403500817/photo/the-craggies-in-the-blue-ridge-mountains.jpg?s=612x612&w=0&k=20&c=N-pGA8OClRVDzRfj_9AqANnOaDS3devZWwrQNwZuDSk=",
    name: "India",
  ),
];
List imageDataVertical = [
  ImageModel(
    image:
        "https://media.istockphoto.com/id/1403500817/photo/the-craggies-in-the-blue-ridge-mountains.jpg?s=612x612&w=0&k=20&c=N-pGA8OClRVDzRfj_9AqANnOaDS3devZWwrQNwZuDSk=",
    name: 'Beach Paradise',
  ),
  ImageModel(
    image:
        'https://static.vecteezy.com/system/resources/thumbnails/049/855/771/small/nature-background-high-resolution-wallpaper-for-a-serene-and-stunning-view-free-photo.jpg',
    name: 'Mountain Adventure',
  ),
  ImageModel(
    image:
        'https://media.istockphoto.com/id/1403500817/photo/the-craggies-in-the-blue-ridge-mountains.jpg?s=612x612&w=0&k=20&c=N-pGA8OClRVDzRfj_9AqANnOaDS3devZWwrQNwZuDSk=',
    name: 'City Lights',
  ),
  ImageModel(
    image:
        'https://media.istockphoto.com/id/1403500817/photo/the-craggies-in-the-blue-ridge-mountains.jpg?s=612x612&w=0&k=20&c=N-pGA8OClRVDzRfj_9AqANnOaDS3devZWwrQNwZuDSk=',
    name: 'City Lights',
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Travel Explorer"),
        actions: [Icon(Icons.notifications)],
      ),
      drawer: Drawer(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                hint: Text("Search Destinations"),
              ),
            ),
            Text(
              "Popular Destinations",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: imageDataHorizontal.length,
                itemBuilder: (context, index) {
                  ImageModel data = imageDataHorizontal[index];
                  return HorizontalContainer(
                    image: data.image,
                    name: data.name,
                  );
                },
              ),
            ),
            // SizedBox(
            // height: 180,
            // child: ListView(
            // scrollDirection: Axis.horizontal,
            // children: [
            // HorizontalContainer(
            // image: imageDataHorizontal[0],
            // name: 'Nepal',
            // ),
            // HorizontalContainer(
            // image: imageDataHorizontal[1],
            // name: "India",
            // ),
            // HorizontalContainer(
            // image: imageDataHorizontal[2],
            // name: "China",
            // ),
            // ],
            // ),
            // ),
            Text(
              "Recommended Tour",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: imageDataVertical.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  ImageModel data = imageDataVertical[index];
                  return VerticalContainer(image: data.image, name: data.name);
                },
                // children: [
                // VerticalContainer(
                // image: imageDataVertical[0],
                // name: 'Beach Paradise',
                // ),
                // VerticalContainer(
                // image: imageDataVertical[1],
                // name: 'Mountain Adventure',
                // ),
                // VerticalContainer(
                // image: imageDataVertical[2],
                // name: 'City Lights',
                // ),
                // VerticalContainer(
                // image: imageDataVertical[3],
                // name: 'Beach Paradise',
                // ),
                // // VerticalContainer(
                // // image: imageDataVertical[4],
                // // name: 'Beach Paradise',
                // // ),
                // ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VerticalContainer extends StatelessWidget {
  const VerticalContainer({super.key, required this.image, required this.name});
  final String image;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 225, 219, 209),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.network(image, height: 120, width: 180),
          SizedBox(width: 10),
          Text(
            name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class HorizontalContainer extends StatelessWidget {
  const HorizontalContainer({
    super.key,
    required this.image,
    required this.name,
  });
  final String image;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      height: 200,
      width: 200,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 225, 219, 209),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.network(image),
          Text(
            name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
