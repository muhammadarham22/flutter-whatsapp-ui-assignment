import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Name: Muhammad Arham Shaikh
// Roll Number: BSSE 2380241
// Assignment: WhatsApp UI

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WhatsAppUI(),
    );
  }
}

class WhatsAppUI extends StatelessWidget {
  const WhatsAppUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF075E54),
        title: const Text("WhatsApp"),
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 15),
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),
      body: ListView(
        children: const [
          ChatTile(
            name: "Ali",
            message: "Bro assignment done?",
            time: "9:30 AM",
          ),
          ChatTile(
            name: "Sara",
            message: "See you tomorrow!",
            time: "Yesterday",
          ),
          ChatTile(name: "Ahmed", message: "Send me notes please", time: "Mon"),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF25D366),
        onPressed: () {},
        child: Icon(Icons.message),
      ),
    );
  }
}

class ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;

  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Colors.green,
        child: Icon(Icons.person, color: Colors.white),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(message),
      trailing: Text(time),
    );
  }
}
