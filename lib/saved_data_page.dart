import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SavedDataPage extends StatefulWidget {
  const SavedDataPage({super.key});

  @override
  State<SavedDataPage> createState() => _SavedDataPageState();
}

class _SavedDataPageState extends State<SavedDataPage> {
  String name = "";
  String email = "";
  String phone = "";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString("name") ?? "Not Saved";
      email = prefs.getString("email") ?? "Not Saved";
      phone = prefs.getString("phone") ?? "Not Saved";
    });
  }

  Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Data"),
        backgroundColor: const Color.fromARGB(255, 109, 123, 148),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 50,),
              Card(
                 elevation: 5,
                 shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Container(
                width: double.infinity,   // ← يجعل الكارد يأخذ عرض الشاشة
                padding: const EdgeInsets.all(20),
                child: Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                  infoItem("Name", name),
                  SizedBox(height: 15),

                    infoItem("Email", email),
                    SizedBox(height: 15),

                   infoItem("Phone", phone),
      ],
    ),
  ),
),

            

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: clearData,
                child: const Text("Delete All"),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget infoItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 5),
        Text(value,
            style: TextStyle(fontSize: 16, color: Colors.grey[800])),
      ],
    );
  }
}
