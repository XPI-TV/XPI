import 'package:flutter/material.dart';

class ContestantLivePage extends StatelessWidget {
  const ContestantLivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🔴 Contestant Live - 20 Girls')),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: 20,
        itemBuilder: (_, i) => Card(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(radius: 35, child: Icon(Icons.person, size: 40)),
              const SizedBox(height: 10),
              Text('Contestant ${i + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const Text('🔴 LIVE', style: TextStyle(color: Colors.red)),
              ElevatedButton(onPressed: () {}, child: const Text('Vote')),
            ],
          ),
        ),
      ),
    );
  }
}
