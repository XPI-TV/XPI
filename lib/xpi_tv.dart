import 'package:flutter/material.dart';

class XpiTvPage extends StatelessWidget {
  const XpiTvPage({super.key});

  @override
  Widget build(BuildContext context) {
    final channels = [
      '🔴 XPI Live News',
      '⚽ XPI Sports Live',
      '🎵 XPI Music TV',
      '🎬 XPI Movies',
      '🌍 World Live',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('📺 XPI TV Live')),
      body: ListView.builder(
        itemCount: channels.length,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            leading: const Icon(Icons.play_circle_fill, color: Colors.red, size: 40),
            title: Text(channels[i]),
            subtitle: const Text('Watch • Live • Earn'),
            trailing: const Text('LIVE', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            onTap: () {},
          ),
        ),
      ),
    );
  }
}
