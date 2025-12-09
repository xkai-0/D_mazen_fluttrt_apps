import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'saved_data_page.dart';

class HomePage extends StatefulWidget {
  final Function onThemeChanged;

  const HomePage({super.key, required this.onThemeChanged});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController nameCon = TextEditingController();
  final TextEditingController emailCon = TextEditingController();
  final TextEditingController phoneCon = TextEditingController();

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", nameCon.text);
    await prefs.setString("email", emailCon.text);
    await prefs.setString("phone", phoneCon.text);

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Saved Successfully!")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shared Preferences App"),
        backgroundColor: const Color.fromARGB(255, 98, 132, 115),
       
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 30,),
            TextField(
              controller: nameCon,
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),),
            ),
             SizedBox(height: 30,),
            TextField(
              controller: emailCon,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),),
            ),
             SizedBox(height: 30,),
            TextField(
              controller: phoneCon,
              decoration: const InputDecoration(
                labelText: "Phone",
                border: OutlineInputBorder(),),
            ),


            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveData,
              child: const Text("Save Data", style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const SavedDataPage()));
              },
              child: const Text("View Saved Data" ,style: TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
            ),
          ],
        ),
      ),
    );
  }
}
