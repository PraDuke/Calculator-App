import 'package:flutter/material.dart';

void main() => runApp(CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  CalculatorScreenState createState() => CalculatorScreenState();
}

class CalculatorScreenState extends State<CalculatorScreen> {
  String output = "0";

  Widget buildButton(String text, {Color color = Colors.black54}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
          onPressed: () {
            setState(() {
              if (text == "C") {
                output = "0";
              } else if (text == "DEL") {
                output = output.length > 1
                    ? output.substring(0, output.length - 1)
                    : "0";
              } else if (text == "=") {
                try {
                  output = _calculate(output);
                } catch (e) {
                  output = "Error";
                }
              } else {
                if (output == "0") {
                  output = text;
                } else {
                  output += text;
                }
              }
            });
          },
        ),
      ),
    );
  }

  String _calculate(String input) {
    // ตรงนี้สามารถใช้ package เช่น "math_expressions"
    // ตอนนี้จะเขียนแบบง่าย ๆ
    return input; // แก้เป็นฟังก์ชันคำนวณจริง
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.centerRight,
              child: Text(
                output,
                style: TextStyle(fontSize: 48, color: Colors.white),
              ),
            ),
            Divider(color: Colors.white),
            Column(
              children: [
                Row(
                  children: [
                    buildButton("C", color: Colors.red),
                    buildButton("%"),
                    buildButton("DEL", color: Colors.orange),
                    buildButton("/"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("7"),
                    buildButton("8"),
                    buildButton("9"),
                    buildButton("×"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("4"),
                    buildButton("5"),
                    buildButton("6"),
                    buildButton("-"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("1"),
                    buildButton("2"),
                    buildButton("3"),
                    buildButton("+"),
                  ],
                ),
                Row(
                  children: [
                    buildButton("00"),
                    buildButton("0"),
                    buildButton("."),
                    buildButton("="),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
