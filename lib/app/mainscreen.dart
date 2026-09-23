import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/news_screen.dart';

class Mainscreen extends StatelessWidget {
  const Mainscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsScreen() ,
    );
  }
}