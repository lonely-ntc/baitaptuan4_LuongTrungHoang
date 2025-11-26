import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesScreen extends StatefulWidget {
  @override
  _SharedPreferencesScreenState createState() => _SharedPreferencesScreenState();
}

class _SharedPreferencesScreenState extends State<SharedPreferencesScreen> {
  final TextEditingController _nameController = TextEditingController(); // TextField for entering a name [cite: 28]
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  String _savedName = 'No data available';
  String _savedAge = 'N/A';
  String _savedEmail = 'N/A';
  String _savedTimestamp = 'N/A'; // Bonus: Display the last saved timestamp [cite: 35]

  @override
  void initState() {
    super.initState();
    _loadData(); // Tải dữ liệu khi khởi tạo
  }

  // Hàm Lưu Tên, Tuổi, Email và Timestamp
  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final name = _nameController.text.isEmpty ? 'Guest' : _nameController.text;
    final timestamp = DateTime.now().toString();

    // Lưu tên (Save Name) [cite: 25]
    await prefs.setString('username', name);

    // Bonus: Lưu age, email [cite: 34]
    if (_ageController.text.isNotEmpty) {
      await prefs.setInt('age', int.tryParse(_ageController.text) ?? 0);
    }
    await prefs.setString('email', _emailController.text);

    // Bonus: Lưu timestamp
    await prefs.setString('last_saved_time', timestamp);

    _nameController.clear();
    _ageController.clear();
    _emailController.clear();
    _loadData(); // Cập nhật UI
  }

  // Hàm Hiển thị Tên, Tuổi, Email và Timestamp
  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    // Show Name (Truy xuất và hiển thị) [cite: 26]
    final name = prefs.getString('username');
    final age = prefs.getInt('age');
    final email = prefs.getString('email');
    final timestamp = prefs.getString('last_saved_time');

    setState(() {
      // Proper handling when no data is available [cite: 31]
      _savedName = name ?? 'No data available (Please save first)';
      _savedAge = age == null || age == 0 ? 'N/A' : age.toString();
      _savedEmail = email?.isNotEmpty == true ? email! : 'N/A';
      _savedTimestamp = timestamp ?? 'N/A';
    });
  }

  // Hàm Xóa Dữ Liệu (Bonus: Clear button) [cite: 33]
  Future<void> _clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear(); // Xóa tất cả dữ liệu
    _loadData();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Data Cleared!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('3. Shared Preferences Demo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TextField(controller: _nameController, decoration: InputDecoration(labelText: 'Enter Username'),),
            TextField(controller: _ageController, decoration: InputDecoration(labelText: 'Enter Age (Bonus)'), keyboardType: TextInputType.number,),
            TextField(controller: _emailController, decoration: InputDecoration(labelText: 'Enter Email (Bonus)'), keyboardType: TextInputType.emailAddress,),
            SizedBox(height: 20),

            ElevatedButton(onPressed: _saveData, child: Text('Save Name & Data')), // Save Name button [cite: 29]
            SizedBox(height: 10),
            ElevatedButton(onPressed: _loadData, child: Text('Show Name & Data'), style: ElevatedButton.styleFrom(backgroundColor: Colors.green),), // Show Name button [cite: 30]
            SizedBox(height: 10),
            ElevatedButton(onPressed: _clearData, child: Text('Clear All Data (Bonus)'), style: ElevatedButton.styleFrom(backgroundColor: Colors.red),),

            SizedBox(height: 30),
            Divider(),

            Text('**SAVED DATA:**', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text('Username: **$_savedName**', style: TextStyle(fontSize: 16)),
            Text('Age: **$_savedAge**', style: TextStyle(fontSize: 16)),
            Text('Email: **$_savedEmail**', style: TextStyle(fontSize: 16)),
            Text('Last Saved: **$_savedTimestamp**', style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
          ],
        ),
      ),
    );
  }
}