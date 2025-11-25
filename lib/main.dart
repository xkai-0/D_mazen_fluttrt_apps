import 'package:flutter/material.dart';
import 'login_page.dart';
import 'file_helper.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<Widget> _decideStartPage() async {
    String? user = await FileHelper.readUsername();


    if (user != null && user.trim().isNotEmpty) {
      return HomeScreen();
    }


    return LoginScreen();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _decideStartPage(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'File Login',
          home: snapshot.data as Widget,
        );
      },
    );
  }
}
