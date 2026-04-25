import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Home(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
    );
  }
}

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double price = 60000;
  String decision = "HOLD";

  @override
  void initState() {
    super.initState();

    Timer.periodic(Duration(seconds: 3), (timer) {
      setState(() {
        price += Random().nextDouble() * 1000 - 500;

        if (Random().nextBool()) {
          decision = "BUY";
        } else {
          decision = "SELL";
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CryptoMind")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("\$ ${price.toStringAsFixed(2)}", style: TextStyle(fontSize: 28)),
            SizedBox(height: 20),
            Text(decision, style: TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
