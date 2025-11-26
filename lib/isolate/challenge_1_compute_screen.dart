import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // Cần thiết cho compute

// Hàm tính giai thừa (Phải là hàm top-level)
String factorial(int n) {
  BigInt result = BigInt.one;
  for (int i = 1; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result.toString();
}

class IsolateChallenge1Screen extends StatefulWidget {
  @override
  _IsolateChallenge1ScreenState createState() => _IsolateChallenge1ScreenState();
}

class _IsolateChallenge1ScreenState extends State<IsolateChallenge1Screen> {
  String _result = 'No calculation started';
  bool _isLoading = false;
  final int numberToCalculate = 30000; // Large number (e.g., 30,000!) [cite: 45]

  Future<void> _calculateFactorial() async {
    setState(() {
      _isLoading = true; // Shows loading/progress on the UI [cite: 47]
      _result = 'Calculating $numberToCalculate! using Isolate...';
    });

    try {
      // Uses an isolate (compute) for the heavy calculation [cite: 46]
      final result = await compute(factorial, numberToCalculate);

      setState(() {
        // Displays the result once completed [cite: 48]
        _result = 'Calculation complete. The result is ${result.length} digits long. Last 10 digits: ${result.substring(result.length - 10)}';
      });
    } catch (e) {
      setState(() {
        _result = 'Error during calculation: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('5. Isolate Challenge 1')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(_result, textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
              SizedBox(height: 20),
              if (_isLoading)
                CircularProgressIndicator(),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _isLoading ? null : _calculateFactorial,
                child: Text('Calculate $numberToCalculate!'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}