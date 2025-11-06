import 'package:flutter/material.dart';
void main() {
  runApp(const MyWidget());
}
class MyWidget extends StatelessWidget {
  const MyWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
         debugShowCheckedModeBanner: false,
        theme: ThemeData(
        textTheme: TextTheme(
        bodyMedium: TextStyle(
        fontSize: 18,
         fontFamily: 'Roboto',
        fontWeight: FontWeight.w500,
        color: const Color.fromARGB(255, 228, 220, 220),
      ),
        titleLarge: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.bold,
           ),
        )
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text('CV',style: TextStyle(color: const Color.fromARGB(255, 236, 233, 233),)),
          
        ),
         

        body: SingleChildScrollView(
        child:   Column(
          children: [
            Container(
              width: double.infinity,
               color: const Color.fromARGB(255, 236, 233, 233),
                padding: const EdgeInsets.all(10),
                 child: Column(
                 children: [
                  SizedBox(height: 10),
                  CircleAvatar(
                     radius: 50,
                     backgroundImage: Image.asset('image/image.jpg').image,
                   ),
             SizedBox(height: 10),
              Text('KHOLOUD BIN MADSHAL',style: TextStyle(color: Colors.black),),
             Text('Application Developer',style: TextStyle(color: Colors.black),),
             ],
           ),
         ),

            SizedBox(height: 10),
            Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: 
            Container(
              width: double.infinity,
               decoration: BoxDecoration(
               color: const Color.fromARGB(255, 62, 58, 58),
                borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(width: 15),
                      Text('Email:'),
                      SizedBox(width: 8),
                      Text('kholoud@gmail.com')
                    ],
                  ),
                  Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(width: 15),
                      Text('Phone:'),
                      SizedBox(width: 8),
                      Text('780000079'),
                    ],
                  )
                ],
              ),
            ),),
           
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child:
            Container(
               decoration: BoxDecoration(
               color: const Color.fromARGB(255, 62, 58, 58),
                borderRadius: BorderRadius.circular(16),
                ),
               padding: const EdgeInsets.all(10),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('SKILLS',textAlign: TextAlign.center,),
                  Divider(),
                  SizedBox(width: 15),
                  Text('  1-Devloping mopile app'),
                  Text('  2-Good in Database'),

                ],
              ),
            ),),
            Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child:
            Container(
               decoration: BoxDecoration(
               color: const Color.fromARGB(255, 62, 58, 58),
                borderRadius: BorderRadius.circular(16),
                ),
              padding: const EdgeInsets.all(10),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('EDUCATION',textAlign: TextAlign.center,),
                  Divider(),
                  SizedBox(width: 15),
                  Text('  1 - Flutter Course – Al-Ifada Institute'),
                  Text('  2 - Computer Diploma – Al-Najah Institute'),


                ],
              ),
            ),),
            Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child:
            Container(
               decoration: BoxDecoration(
               color: const Color.fromARGB(255, 62, 58, 58),
                borderRadius: BorderRadius.circular(16),
                ),
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('EXPERINCE (Projects / Practical Work)',textAlign: TextAlign.center,),
                  Divider(),
                  SizedBox(width: 15),
                  Text('  1 - Restaurant Management System – C#'),
                  Text('  2 - Training Courses Management System'),
                  Text('  3 - Employee Management System – C++'),
                  


                ],
              ),
            ),
            ),
          ],
        
        ),
      ),
      )
    );

  }
}

