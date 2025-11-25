import 'package:flutter/material.dart';
import 'file_helper.dart';
import 'login_page.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? username;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  void loadUser() async {
    String? name = await FileHelper.readUsername();
    setState(() {
      username = name;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (username == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.teal.shade100,
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Hello, $username ",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () async {
                await FileHelper.deleteUser();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 22, 120, 96),
                minimumSize: const Size(140, 45),
              ),
              child: const Text("Logout",style:TextStyle(color: Color.fromARGB(255, 255, 255, 255)),),
            )
          ],
        ),
      ),
    );
  }
}
