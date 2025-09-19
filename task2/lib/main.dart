import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegistrationPage(),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _ageCtrl = TextEditingController();
  final TextEditingController _numCtrl = TextEditingController();

  List<int> _userNumbers = [];
  String _output = "";

  void _processData() {
    String userName = _nameCtrl.text.trim();
    int userAge = int.tryParse(_ageCtrl.text) ?? 0;

    // Age check
    if (userAge < 18) {
      setState(() {
        _output = "Sorry $userName, you are not eligible to register.";
      });
      return;
    }

    if (_userNumbers.isEmpty) {
      setState(() {
        _output = "Please enter some numbers first.";
      });
      return;
    }

    // Initial values
    int evenSum = 0;
    int oddSum = 0;
    int maxVal = _userNumbers.first;
    int minVal = _userNumbers.first;

    for (var val in _userNumbers) {
      if (val.isEven) {
        evenSum += val;
      } else {
        oddSum += val;
      }

      if (val > maxVal) maxVal = val;
      if (val < minVal) minVal = val;
    }

    setState(() {
      _output = "Sum of Even: $evenSum\n"
          "Sum of Odd: $oddSum\n"
          "Largest Number: $maxVal\n"
          "Smallest Number: $minVal";
    });
  }

  void _addNumber() {
    int? value = int.tryParse(_numCtrl.text);
    if (value != null) {
      setState(() {
        _userNumbers.add(value);
        _numCtrl.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Number Analyzer")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: "Enter Name"),
            ),
            TextField(
              controller: _ageCtrl,
              decoration: const InputDecoration(labelText: "Enter Age"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _numCtrl,
              decoration: const InputDecoration(labelText: "Enter a Number"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _addNumber, child: const Text("Add")),
                ElevatedButton(onPressed: _processData, child: const Text("Calculate")),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              _output,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
