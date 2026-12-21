import 'package:flutter/material.dart';

class XpiWalletPage extends StatefulWidget {
  const XpiWalletPage({super.key});
  @override
  State<XpiWalletPage> createState() => _XpiWalletPageState();
}

class _XpiWalletPageState extends State<XpiWalletPage> {
  int coins = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('💰 XPI Wallet')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('XPI Balance', style: TextStyle(fontSize: 20)),
            Text('$coins Coins', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => coins += 10),
              child: const Text('▶ Watch & Earn +10'),
            ),
          ],
        ),
      ),
    );
  }
}
