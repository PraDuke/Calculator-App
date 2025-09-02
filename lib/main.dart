import 'package:flutter/material.dart';
import 'package:expressions/expressions.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: const CalculatorScreen(),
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

  /// ฟังก์ชันจัดรูปแบบเลขให้มีคอมมา
  String formatNumber(String value) {
    try {
      if (value == "Error") return value;

      double number = double.parse(value);

      // ถ้าเป็นจำนวนเต็ม
      if (number == number.toInt()) {
        return NumberFormat("#,###").format(number.toInt());
      } else {
        return NumberFormat("#,###.########").format(number);
      }
    } catch (e) {
      return value; // ถ้า parse ไม่ได้ก็คืนค่าเดิม
    }
  }

  Widget buildButton(String text, {Color color = Colors.grey}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, color: Colors.white),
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
                  // แปลงเครื่องหมายให้อยู่ในรูปที่ Dart เข้าใจ
                  String expression = output
                      .replaceAll(',', '') // เอาคอมมาออกก่อน eval
                      .replaceAll('×', '*')
                      .replaceAll('÷', '/')
                      .replaceAll('%', '/100');

                  final exp = Expression.parse(expression);
                  const evaluator = ExpressionEvaluator();
                  var result = evaluator.eval(exp, {});

                  // ถ้าเป็นทศนิยม .0 ให้ตัดออก
                  if (result is double && result == result.toInt()) {
                    output = result.toInt().toString();
                  } else {
                    output = result.toString();
                  }
                } catch (e) {
                  output = "Error";
                }
              } else {
                if (output == "0" || output == "Error") {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // แสดงผลลัพธ์
            Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.centerRight,
              child: Text(
                formatNumber(output),
                key: const ValueKey("outputText"),
                style: const TextStyle(fontSize: 48, color: Colors.white),
              ),
            ),
            const Divider(color: Colors.white),
            // ปุ่มเครื่องคิดเลข
            Column(
              children: [
                Row(
                  children: [
                    buildButton("C", color: Colors.red),
                    buildButton("%"),
                    buildButton("DEL", color: Colors.orange),
                    buildButton("÷", color: Colors.blue),
                  ],
                ),
                Row(
                  children: [
                    buildButton("7"),
                    buildButton("8"),
                    buildButton("9"),
                    buildButton("×", color: Colors.blue),
                  ],
                ),
                Row(
                  children: [
                    buildButton("4"),
                    buildButton("5"),
                    buildButton("6"),
                    buildButton("-", color: Colors.blue),
                  ],
                ),
                Row(
                  children: [
                    buildButton("1"),
                    buildButton("2"),
                    buildButton("3"),
                    buildButton("+", color: Colors.blue),
                  ],
                ),
                Row(
                  children: [
                    buildButton("00"),
                    buildButton("0"),
                    buildButton("."),
                    buildButton("=", color: Colors.green),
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
