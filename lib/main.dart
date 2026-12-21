import 'package:flutter/material.dart';

void main() => runApp(const XPIApp());

class XPIApp extends StatelessWidget {
  const XPIApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XPI',
      theme: ThemeData.dark(),
      home: const WorldChatRoom(),
    );
  }
}

class WorldChatRoom extends StatefulWidget {
  const WorldChatRoom({super.key});
  @override
  State<WorldChatRoom> createState() => _WorldChatRoomState();
}

class _WorldChatRoomState extends State<WorldChatRoom> {
  final List<String> messages = ['Welcome to XPI World Chat Room 🌍'];
  final controller = TextEditingController();

  void send() {
    if (controller.text.trim().isEmpty) return;
    setState(() => messages.add(controller.text.trim()));
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🌍 World Chat Room')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (_, i) => ListTile(title: Text(messages[i])),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Type message...'))),
                IconButton(onPressed: send, icon: const Icon(Icons.send)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
