import 'package:flutter/material.dart';

class AsyncDemoScreen extends StatefulWidget {
  @override
  _AsyncDemoScreenState createState() => _AsyncDemoScreenState();
}

class _AsyncDemoScreenState extends State<AsyncDemoScreen> {
  String _status = "Ready to load user";
  bool _isLoading = false;

  Future<void> _loadUser() async {
    if (_isLoading) return;

    // 1. Displays "Loading user..." [cite: 39]
    setState(() {
      _isLoading = true;
      _status = "Loading user...";
    });

    // 2. Waits for 3 seconds [cite: 40]
    await Future.delayed(Duration(seconds: 3));

    // 3. Shows "User loaded successfully!" [cite: 41]
    setState(() {
      _isLoading = false;
      _status = "User loaded successfully!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('4. Async Programming Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              _status,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            if (_isLoading)
              CircularProgressIndicator(),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loadUser,
              child: Text('Start Loading'),
            ),
          ],
        ),
      ),
    );
  }
}