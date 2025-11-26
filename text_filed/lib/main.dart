import 'package:flutter/material.dart';
import 'SecondPage .dart';

void main() {
  runApp(const MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
    home: Homepage(),
    );
  }
}
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
 
  final TextEditingController text1 = TextEditingController();
  final TextEditingController text2 = TextEditingController();
  
void copyText() {
    setState(() {
      text2.text = text1.text;
    });
  }
    void goToPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondPage(value: text1.text),
      ),
    );
  }
   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('ASSIGNMENT'),
      ),
     body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: text1,
              decoration: const InputDecoration(
                labelText: "text 1",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

             TextField(
              controller: text2,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: "text2",
                border: OutlineInputBorder(),
              ),
            ),
             const SizedBox(height: 20),
             ElevatedButton(
              onPressed: copyText,
              child: const Text("enter",style: TextStyle(color: Colors.teal),)
              ),
              const SizedBox(height: 20),
               ElevatedButton(
              onPressed: goToPage,
              child: const Text("Go to Second Page",style: TextStyle(color: Colors.teal),),
            ),


          ]
        ),
  
        ),
    );

  }
  
}
