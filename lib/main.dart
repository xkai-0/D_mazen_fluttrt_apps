import 'package:flutter/material.dart';

void main() {
  runApp(LayoutDemoApp());
}

class LayoutDemoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Flutter Layout Widgets "),
        backgroundColor: const Color.fromARGB(255, 127, 196, 185),),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              sectionTitle("Container"),
              Container(
                height: 100,
                width: double.infinity,
                padding: EdgeInsets.all(16),
                margin: EdgeInsets.only(bottom: 10, top: 10),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    "Container Example",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
              divider(),

              sectionTitle("Row"),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Icon(Icons.star, color: Colors.red, size: 40),
                  Icon(Icons.star, color: Colors.green, size: 40),
                  Icon(Icons.star, color: Colors.blue, size: 40),
                ],
              ),
              divider(),

              sectionTitle("Column"),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Item 1"),
                  Text("Item 2"),
                  Text("Item 3"),
                ],
              ),
              divider(),

              sectionTitle("Expanded"),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(height: 50, color: Colors.red),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(height: 50, color: Colors.green),
                  ),
                ],
              ),
              divider(),

              sectionTitle("Stack"),
              Stack(
                children: [
                  Container(width: 200, height: 200, color: Colors.amber),
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Container(width: 160, height: 160, color: Colors.red),
                  ),
                  Positioned(
                    left: 60,
                    top: 60,
                    child: Text(
                      "Stacked!",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ],
              ),
              divider(),

              sectionTitle("Wrap"),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  Chip(label: Text("Flutter")),
                  Chip(label: Text("Dart")),
                  Chip(label: Text("Layout")),
                  Chip(label: Text("Wrap Widget")),
                  Chip(label: Text("Responsive")),
                ],
              ),
              divider(),

              sectionTitle("ListView"),
              Container(
                height: 150,
                child: ListView(
                  children: [
                    ListTile(title: Text("Item 1")),
                    ListTile(title: Text("Item 2")),
                    ListTile(title: Text("Item 3")),
                    ListTile(title: Text("Item 4")),
                  ],
                ),
              ),
              divider(),

              sectionTitle("GridView"),
              Container(
                height: 200,
                child: GridView.count(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  children: [
                    Container(color: Colors.blue),
                    Container(color: Colors.red),
                    Container(color: Colors.green),
                    Container(color: Colors.orange),
                    Container(color: Colors.purple),
                    Container(color: Colors.teal),
                  ],
                ),
              ),
              divider(),
            ],
          ),
        ),
      ),
    );
  }


  Widget divider() {
    return Column(
      children: [
        SizedBox(height: 20),
        Divider(
          color: Colors.grey,
          thickness: 1,
          height: 30,
        ),
        SizedBox(height: 20),
      ],
    );
  }

  Widget sectionTitle(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}
