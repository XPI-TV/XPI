import 'package:flutter/material.dart';

class PrivateChatPage extends StatefulWidget {
  const PrivateChatPage({super.key});
  @override
  State<PrivateChatPage> createState() => _PrivateChatPageState();
}

class _PrivateChatPageState extends State<PrivateChatPage> {
  bool paid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🔐 Private Chat Live')),
      body: paid
          ? ListView.builder(
              itemCount: 20,
              itemBuilder: (_, i) => ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text('Contestant ${i + 1}'),
                subtitle: const Text('Tap to chat privately'),
                trailing: const Icon(Icons.chat),
              ),
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.lock, size: 80),
                  const SizedBox(height: 15),
                  const Text('Private Chat Live', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const Text('₦500 / month', style: TextStyle(fontSize: 20)),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => setState(() => paid = true),
                    child: const Text('Pay ₦500 & Unlock'),
                  ),
                ],
              ),
            ),
    );
  }
}
