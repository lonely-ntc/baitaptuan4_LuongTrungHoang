import 'package:flutter/material.dart';

class ContactListScreen extends StatelessWidget {
  final List<String> contacts = List.generate(20, (index) => 'Contact ${index + 1}');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('1. List View Exercise (Bonus)')),
      // Tạo danh sách cuộn được của các liên hệ
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            // Hình đại diện Placeholder Avatar Image
            leading: CircleAvatar(
              backgroundColor: Colors.indigo.shade100,
              child: Icon(Icons.person, color: Colors.indigo),
            ),
            title: Text(contacts[index]),
            subtitle: Text('Mobile: 0987-654-${100 + index}'),
            trailing: Icon(Icons.phone),
            onTap: () {
              // ...
            },
          );
        },
      ),
    );
  }
}