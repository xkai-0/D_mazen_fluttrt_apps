import 'package:flutter/material.dart';

void main() {
  runApp(ToDoApp());
}

class ToDoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ToDoHomePage(),
    );
  }
}

class ToDoHomePage extends StatefulWidget {
  @override
  State<ToDoHomePage> createState() => _ToDoHomePageState();
}

class _ToDoHomePageState extends State<ToDoHomePage> {
  final TextEditingController _controller = TextEditingController();

  List<String> tasks = []; // قائمة المهام

  void addTask() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        tasks.add(_controller.text); // إضافة مهمة جديدة
      });
      _controller.clear(); // مسح الحقل
    }
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index); // حذف مهمة
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 92, 67, 97),
        title: Text("To-Do List",style: TextStyle(color: Colors.white)),
        centerTitle: true,
        
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 50,),

          
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "Enter a Task",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            
            ElevatedButton(
              onPressed: addTask,
              child: Text("Add Task" ,style: TextStyle(color: Color.fromARGB(255, 92, 67, 97), ),),
            ),

            SizedBox(height: 20),

            
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    color:  Color.fromARGB(113, 236, 188, 246), 
                    child: ListTile(
                      title: Text(tasks[index] , style: TextStyle(color: Colors.white),),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () => deleteTask(index),
                      ),
                    ),
                  );
                },
              ),
            )

          ],
        ),
      ),
    );
  }
}
