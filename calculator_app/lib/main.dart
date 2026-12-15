// The Material widgets are still exported by Flutter's SDK; keep this import
// until the SDK's replacement material_ui package is available to this app.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) => const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CalculatorPage(),
      );
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});
  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final n1 = TextEditingController(), n2 = TextEditingController();
  String result = '0';

  @override
  void dispose() {
    n1.dispose();
    n2.dispose();
    super.dispose();
  }

  void calc(String op) {
    final a = double.tryParse(n1.text.trim()),
        b = double.tryParse(n2.text.trim());
    if (a == null || b == null) {
      setState(() => result = 'Enter numbers');
    } else if (op == '÷' && b == 0) {
      setState(() => result = 'Cannot divide by 0');
    } else {
      final v = op == '+'
          ? a + b
          : op == '-'
              ? a - b
              : op == '×'
                  ? a * b
                  : a / b;
      setState(
          () => result = v % 1 == 0 ? '${v.toInt()}' : v.toStringAsFixed(2));
    }
  }

  Widget numBox(TextEditingController c, String label) => TextField(
        key: ValueKey(label),
        controller: c,
        keyboardType:
            const TextInputType.numberWithOptions(decimal: true, signed: true),
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
          title: const Text('Calculator'),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12)),
                  child: Text('Result: $result',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 28, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 16),
                numBox(n1, 'First number'),
                const SizedBox(height: 12),
                numBox(n2, 'Second number'),
                const SizedBox(height: 18),
                Row(
                  children: [
                    for (final op in ['+', '-', '×', '÷'])
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ElevatedButton(
                            onPressed: () => calc(op),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            child:
                                Text(op, style: const TextStyle(fontSize: 20)),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    n1.clear();
                    n2.clear();
                    setState(() => result = '0');
                  },
                  child: const Text('Clear'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
