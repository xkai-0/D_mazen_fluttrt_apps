import 'package:flutter/material.dart';

void main() {
  runApp(const MisbahaApp());
}

class MisbahaApp extends StatelessWidget {
  const MisbahaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسبحة الأذكار',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: const TasbeehScreen(),
    );
  }
}

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  final List<String> tasbeehList = [
    'سبحان الله',
    'الحمد لله',
    'الله أكبر',
  ];

  late List<int> counters;

  @override
  void initState() {
    super.initState();
    counters = List.filled(tasbeehList.length, 0); 
  }

  void incrementCounter(int index) {
    setState(() {
      counters[index]++;
    });
  }

  void resetAll() {
    setState(() {
      counters = List.filled(tasbeehList.length, 0);
    });
  }

  Widget buildTasbeehCard(String text, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              text,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
           Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 5, 6, 6).withOpacity(0.1), 
              shape: BoxShape.circle,             
              border: Border.all(
                color: Colors.teal,               
                width: 2,                          
              ),
            ),
            child: Text(
              '${counters[index]}',
              style: const TextStyle(
                fontSize: 30,
                color: Color.fromARGB(255, 97, 139, 135),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
            const SizedBox(height: 5),
          ElevatedButton(
            onPressed: () => incrementCounter(index),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 132, 138, 198),
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), 
              ),
            ),
            child: const Text(
              'تسبيح',
              style: TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 217, 242, 239),            
                  ),
            ),
          ),
        ],
      ),
    ),
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مسبحة الأذكار',
       style: TextStyle(
          fontSize: 28,         
          color: Color.fromARGB(255, 70, 64, 112),  
          fontWeight: FontWeight.bold, 
        ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ...List.generate(
              tasbeehList.length,
              (index) =>Center(
                child:buildTasbeehCard(tasbeehList[index], index),
            ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: resetAll,
              icon: const Icon(Icons.refresh),
              label: const Text('تصفير العدادات',
              style: TextStyle(
              fontSize: 20, 
              fontWeight: FontWeight.bold, 
    ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 253, 253, 253),
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 25),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
