import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// The main app
class MyApp extends StatelessWidget {
  final List<Map<String, dynamic>> students = [
    {'name': 'Liam Cruz', 'grade': 'Grade 10'},
    {'name': 'Ava Reyes', 'grade': 'Grade 11'},
    {'name': 'Noah Santos', 'grade': 'Grade 12'},
    {'name': 'Emma Dela Cruz', 'grade': 'Grade 10'},
  ];

  // Function to show message (this function will be passed as parameter)
  void showSnackMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Student Information List'),
          backgroundColor: Colors.blueAccent,
        ),
        body: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];
            return StudentCard(
              name: student['name'],
              grade: student['grade'],
              onTap: (msg) => showSnackMessage(context, msg), // passing function
              onMessage: (msg) => showSnackMessage(context, msg), // passing function
            );
          },
        ),
      ),
    );
  }
}

// Custom Widget that accepts functions as parameters
class StudentCard extends StatelessWidget {
  final String name;
  final String grade;
  final Function(String) onTap;     // function parameter
  final Function(String) onMessage; // function parameter

  const StudentCard({
    Key? key,
    required this.name,
    required this.grade,
    required this.onTap,
    required this.onMessage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: const Icon(Icons.person, color: Colors.blue),
        title: Text(name),
        subtitle: Text(grade),
        trailing: ElevatedButton(
          onPressed: () => onMessage('Message sent to $name.'), // function call
          child: const Text('Message'),
        ),
        onTap: () => onTap('$name is in $grade.'), // function call
      ),
    );
  }
}