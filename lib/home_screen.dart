import 'package:flutter/material.dart';
import 'package:flutter_application_27/main.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MyNotifier notifier = MyNotifier();

    return Scaffold(
      appBar: AppBar(title: Text("FutureBuilder")),
      body: FutureBuilder<String>(
        future: notifier.loadData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Ошибка: ${snapshot.error}"));
          }

          if (snapshot.hasData) {
            return Center(
              child: Text(
                snapshot.data!,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            );
          }

          return SizedBox();
        },
      ),
    );
  }
}
