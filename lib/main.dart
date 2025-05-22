import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'home_page.dart'; // HomePage ekranını buradan import ediyorum

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Numeroloji Rehberi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomePage(),
    );
  }
}
