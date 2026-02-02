import 'package:flutter/material.dart';
void main() {
  runApp(MyApp()); // removed const (very common human thing)
}
class MyApp extends StatelessWidget {
  MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductPage(),
    );
  }
}
class ProductPage extends StatefulWidget {
  @override
  State<ProductPage> createState() => _ProductPageState();
}
class _ProductPageState extends State<ProductPage> {
  String mainImage = "https://via.placeholder.com/450";
  int qty = 1;
  int basePrice = 2999;
  String message = "";
  List<String> images = [
    "https://via.placeholder.com/450",
    "https://via.placeholder.com/450/ff4444",
    "https://via.placeholder.com/450/4488ff",
  ];
  void addToCart() {
    setState(() {
      message = "Added ✔";
    });
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          message = "";
        });
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff6f6f6),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  mainImage,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: images.map((img) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        mainImage = img;
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(img, height: 60, width: 60),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 18),
              Text(
                "Smart Headphones",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5),
              Text("Wireless • Noise Cancelling • 40hr Battery"),
              SizedBox(height: 12),
              Text(
                "₹${basePrice * qty}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 10),
              DropdownButton<int>(
                value: qty,
                items: [1, 2, 3].map((val) {
                  return DropdownMenuItem(
                    value: val,
                    child: Text("Qty: $val"),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    qty = value ?? 1; // small defensive coding
                  });
                },
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: addToCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                child: Text("Add to Cart"),
              ),
              SizedBox(height: 8),
              Text(
                message,
                style: TextStyle(color: Colors.green),
              )
            ],
          ),
        ),
      ),
    );
  }
}

