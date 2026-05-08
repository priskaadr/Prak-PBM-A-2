import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Widget utama
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterPage(),
    );
  }
}

// Stateful Widget untuk counter
class CounterPage extends StatefulWidget {
  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {

  // Variabel counter
  int angka = 1;

  // Function tambah angka
  void tambahAngka() {
    setState(() {
      angka++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Background biru
      backgroundColor: Color(0xFF0B78B5),

      body: Center(
        child: Container(
          width: 220,
          height: 420,

          decoration: BoxDecoration(
            color: Colors.grey[200],
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // TEXT ANGKA
              Text(
                "$angka",
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 40),

              // BUTTON TAMBAH
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.black, // warna text/icon tombol

                  minimumSize: Size(70, 70),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                onPressed: tambahAngka,

                child: Text(
                  "+",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}