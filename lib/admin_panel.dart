import 'package:flutter/material.dart';

class AdminPanelPage extends StatelessWidget {
  const AdminPanelPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      '👥 Total Users: 0',
      '🔴 Contestants Live: 20',
      '💰 Private Chat Sales: ₦0',
      '🗳️ Total Votes: 0',
      '➕ Add Contestant',
      '🚫 Remove Contestant',
      '📢 Send Announcement',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('👑 Admin Panel')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            title: Text(items[i]),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
        ),
      ),
    );
  }
}
