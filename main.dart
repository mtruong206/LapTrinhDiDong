import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();
  String selectedOperator = '+';
  String resultText = '';

  void calculate() {
    double? n1 = double.tryParse(num1Controller.text);
    double? n2 = double.tryParse(num2Controller.text);

    if (n1 == null || n2 == null) {
      setState(() {
        resultText = '';
      });
      return;
    }

    double res = 0;
    if (selectedOperator == '+') res = n1 + n2;
    if (selectedOperator == '-') res = n1 - n2;
    if (selectedOperator == '*') res = n1 * n2;
    if (selectedOperator == '/') {
      if (n2 == 0) {
        setState(() {
          resultText = 'Không thể chia cho 0';
        });
        return;
      }
      res = n1 / n2;
    }

    setState(() {
      resultText = res % 1 == 0 ? res.toInt().toString() : res.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E3A8A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text('Thực hành 03', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Ô nhập số thứ nhất
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onChanged: (_) => calculate(),
            ),
            const SizedBox(height: 16),

            // Hàng 4 nút chọn phép toán
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOpButton('+', Colors.redAccent),
                _buildOpButton('-', Colors.amber[700]!),
                _buildOpButton('*', Colors.indigoAccent),
                _buildOpButton('/', Colors.black87),
              ],
            ),
            const SizedBox(height: 16),

            // Ô nhập số thứ hai
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onChanged: (_) => calculate(),
            ),
            const SizedBox(height: 24),

            // Hiển thị kết quả
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Kết quả: $resultText',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpButton(String op, Color color) {
    bool isSelected = selectedOperator == op;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedOperator = op;
        });
        calculate();
      },
      child: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          border: isSelected ? Border.all(color: Colors.black, width: 3) : null,
        ),
        child: Center(
          child: Text(
            op,
            style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}