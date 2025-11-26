import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String value;

  const SecondPage({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("Second Page"),
      ),
      body: Center(
        child: Text(
          "The value passed is:\n$value ",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 24 ,color: Colors.teal),
        ),
      ),
    );
  }
}
