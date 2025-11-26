import 'package:flutter/material.dart';
// Sửa lỗi: Import các tệp từ các thư mục con
import 'list_view/list_view_screen.dart';
import 'grid_view/grid_gallery_screen.dart';
import 'shared_prefs/shared_prefs_screen.dart';
import 'async/async_demo_screen.dart';
import 'isolate/challenge_1_compute_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 4 Exercises',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ExercisesHomeScreen(),
    );
  }
}

class ExercisesHomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> exercises = [
    {'title': '1. List View Exercise (Bonus)', 'screen': ContactListScreen()},
    {'title': '2. Grid View Exercise (Bonus)', 'screen': GridGalleryScreen()},
    {'title': '3. Shared Preferences Exercise', 'screen': SharedPreferencesScreen()},
    {'title': '4. Asynchronous Programming', 'screen': AsyncDemoScreen()},
    {'title': '5. Isolate Challenge 1 (Compute)', 'screen': IsolateChallenge1Screen()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Week 4 Exercises')),
      body: ListView.builder(
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          final exercise = exercises[index];
          return ListTile(
            leading: CircleAvatar(child: Text('${index + 1}')),
            title: Text(exercise['title']),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => exercise['screen']),
              );
            },
          );
        },
      ),
    );
  }
}