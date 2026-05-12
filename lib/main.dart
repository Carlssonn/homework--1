import 'package:flutter/material.dart';
import 'package:flutter_application_27/home_screen.dart';

void main() {
  runApp( MainApp());
}

class MainApp extends StatelessWidget {
   MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class MyNotifier extends ChangeNotifier {
  Future<String> loadData() async {
    await Future.delayed( Duration(seconds: 5));
    return "Данные загружены";
  }
}