import 'package:flutter/material.dart';

void main() {
  runApp(const NumberPyramidApp());
}

class NumberPyramidApp extends StatelessWidget {
  const NumberPyramidApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PyramidPage(),
    );
  }
}

class PyramidPage extends StatefulWidget {
  const PyramidPage({super.key});

  @override
  State<PyramidPage> createState() => _PyramidPageState();
}

class _PyramidPageState extends State<PyramidPage> {
  final TextEditingController _rowsController = TextEditingController();
  String _output = "";

  void _generatePyramid() {
    int? n = int.tryParse(_rowsController.text.trim());

    if (n == null || n <= 0) {
      setState(() {
        _output = "⚠️ Please provide a positive number.";
      });
      return;
    }

    StringBuffer buffer = StringBuffer();
    for (int i = 1; i <= n; i++) {
      for (int j = 1; j <= i; j++) {
        buffer.write("$j ");
      }
      buffer.writeln();
    }

    setState(() {
      _output = buffer.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Number Pyramid"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _rowsController,
              decoration: const InputDecoration(
                labelText: "Enter rows",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: ElevatedButton(
                onPressed: _generatePyramid,
                child: const Text("Generate Pattern"),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _output,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
