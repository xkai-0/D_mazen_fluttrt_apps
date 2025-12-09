import 'package:flutter/material.dart';

void main() {
  runApp(const ProductApp());
}

class ProductApp extends StatelessWidget {
  const ProductApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProductListingPage(),
    );
  }
}

class ProductListingPage extends StatelessWidget {
  const ProductListingPage({super.key});

  // قائمة المنتجات
  final List<Map<String, dynamic>> products = const [
    {
      "title": "iPhone",
      "subtitle": "iPhone is the stylist phone ever",
      "price": 1000,
      "color": Colors.purple
    },
    {
      "title": "Pixel",
      "subtitle": "Pixel is the most featureful phone ever",
      "price": 800,
      "color": Colors.blue
    },
    {
      "title": "Laptop",
      "subtitle": "Laptop is most productive development tool",
      "price": 2000,
      "color": Colors.green
    },
    {
      "title": "Tablet",
      "subtitle": "Tablet is the most useful device ever for meeting",
      "price": 1500,
      "color": Colors.yellow
    },
    {
      "title": "Pendrive",
      "subtitle": "Pendrive is very useful storage device",
      "price": 100,
      "color": Colors.brown
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Listing"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        itemBuilder: (context, index) {
          var product = products[index];

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 15),
            child: Row(
              children: [
                // جزء اللون على اليسار
                Container(
                  width: 120,
                  height: 120,
                  color: product["color"],
                  alignment: Alignment.center,
                  child: Text(
                    product["title"].toString().toLowerCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // معلومات المنتج
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product["title"],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(product["subtitle"]),
                        const SizedBox(height: 10),
                        Text(
                          "Price: ${product["price"]}",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
