import 'package:flutter/material.dart';
import 'two.dart';
import 'three.dart';
import 'four.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vaibhavs App',
      home: MyHome(),   // yaha MyHome call hoga
    );
  }
}

// Stateful Widget
class MyHome extends StatefulWidget {
  @override
  State<MyHome> createState() => _MyHomeState();
}

// State Class
class _MyHomeState extends State<MyHome> {
  int alfa = 0;

  final gama =[
    SecondPage(),
    Thirdpage(),
    Fourpage(),
  ];
bita (index){
  setState(() {
    alfa = index;
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),

      body:gama[alfa] ,

          bottomNavigationBar: BottomNavigationBar(
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.red,
            onTap: bita,
            currentIndex: alfa,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'home'
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.feed_outlined),
                label: 'Form'
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.account_circle),
                label: 'Account'
              ),
            ],
          ),

    );
  }
}