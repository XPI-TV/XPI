import 'package:flutter/material.dart';

void main() => runApp(const XpiGoldApp());

const bg = Color(0xFF07111F);
const card = Color(0xFF10233D);
const gold = Color(0xFFFFC400);

class XpiGoldApp extends StatelessWidget {
  const XpiGoldApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'XPI GOLD',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(primary: gold, surface: card),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final pages = const [WorldChat(), LivePage(), PrivatePage(), AdminPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('👑 XPI GOLD', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
        actions: const [
          Padding(padding: EdgeInsets.all(12), child: Chip(label: Text('● LIVE', style: TextStyle(color: Colors.red))))
        ],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: card,
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.public), label: 'World'),
          NavigationDestination(icon: Icon(Icons.live_tv), label: 'Live'),
          NavigationDestination(icon: Icon(Icons.lock), label: 'Private'),
          NavigationDestination(icon: Icon(Icons.admin_panel_settings), label: 'Admin'),
        ],
      ),
    );
  }
}

class WorldChat extends StatefulWidget {
  const WorldChat({super.key});
  @override
  State<WorldChat> createState() => _WorldChatState();
}

class _WorldChatState extends State<WorldChat> {
  final controller = TextEditingController();
  final messages = <String>[
    'Amina 🇳🇬: Welcome to XPI GOLD! 👑',
    'John 🇬🇧: Who will win today?',
    'Grace 🇬🇭: Team Amina 🔥',
  ];

  void send() {
    if (controller.text.trim().isEmpty) return;
    setState(() => messages.add('You: ${controller.text.trim()}'));
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const ListTile(
        title: Text('🌍 World Chat Room', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        subtitle: Text('12,458 online • Be respectful'),
      ),
      Expanded(
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: messages.length,
          itemBuilder: (_, i) => Align(
            alignment: messages[i].startsWith('You:') ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(16)),
              child: Text(messages[i]),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(10),
        child: Row(children: [
          Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Type message...', border: OutlineInputBorder()))),
          IconButton(onPressed: send, icon: const Icon(Icons.send, color: gold)),
        ]),
      ),
    ]);
  }
}

class LivePage extends StatefulWidget {
  const LivePage({super.key});
  @override
  State<LivePage> createState() => _LivePageState();
}

class _LivePageState extends State<LivePage> {
  final votes = List<int>.filled(20, 100);
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const ListTile(
        title: Text('🔴 20 Contestants Live', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        subtitle: Text('Tap contestant, vote or send gift'),
      ),
      Expanded(
        child: GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, childAspectRatio: .72, crossAxisSpacing: 8, mainAxisSpacing: 8),
          itemCount: 20,
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => setState(() => selected = i),
            child: Container(
              decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(14), border: Border.all(color: selected == i ? gold : Colors.transparent, width: 2)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const CircleAvatar(child: Icon(Icons.person)),
                Text('Star ${i + 1}'),
                Text('❤️ ${votes[i]}', style: const TextStyle(color: gold)),
              ]),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          Expanded(child: ElevatedButton(onPressed: () => setState(() => votes[selected]++), child: Text('Vote Star ${selected + 1}'))),
          const SizedBox(width: 10),
          Expanded(child: ElevatedButton(onPressed: () => setState(() => votes[selected] += 10), child: const Text('🎁 Send Gift +10'))),
        ]),
      ),
    ]);
  }
}

class PrivatePage extends StatelessWidget {
  const PrivatePage({super.key});
  @override
  Widget build(BuildContext context) {
    final names = ['Amina', 'Grace', 'John', 'Fatima', 'David'];
    return ListView(children: [
      const ListTile(title: Text('🔒 Private Chat', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), subtitle: Text('Tap person to DM or video call')),
      ...names.map((name) => Card(
            color: card,
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(name),
              subtitle: const Text('● Online'),
              trailing: const Icon(Icons.videocam, color: gold),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DmPage(name: name))),
            ),
          )),
    ]);
  }
}

class DmPage extends StatefulWidget {
  final String name;
  const DmPage({super.key, required this.name});
  @override
  State<DmPage> createState() => _DmPageState();
}

class _DmPageState extends State<DmPage> {
  final controller = TextEditingController();
  final messages = <String>['Hello 👋'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.name), actions: [
        IconButton(
          icon: const Icon(Icons.videocam),
          onPressed: () => showDialog(context: context, builder: (_) => AlertDialog(title: const Text('📹 Private Video'), content: Text('Video call with ${widget.name}'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))])),
        )
      ]),
      body: Column(children: [
        Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: messages.length, itemBuilder: (_, i) => ListTile(title: Text(messages[i])))),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(children: [
            Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Private message...', border: OutlineInputBorder()))),
            IconButton(
              icon: const Icon(Icons.send, color: gold),
              onPressed: () {
                if (controller.text.trim().isEmpty) return;
                setState(() => messages.add('You: ${controller.text.trim()}'));
                controller.clear();
              },
            ),
          ]),
        ),
      ]),
    );
  }
}

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});
  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  bool live = true;
  bool voting = true;
  int prize = 500000;

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(14), children: [
      const Text('👑 Admin Control', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      Card(color: card, child: ListTile(title: const Text('💰 Prize Pool'), subtitle: Text('₦$prize', style: const TextStyle(color: gold, fontSize: 20)))),
      SwitchListTile(title: const Text('🔴 Live Show'), value: live, onChanged: (v) => setState(() => live = v)),
      SwitchListTile(title: const Text('🗳️ Voting Open'), value: voting, onChanged: (v) => setState(() => voting = v)),
      ElevatedButton(onPressed: () => setState(() => prize += 10000), child: const Text('Add ₦10,000 to Prize')),
      const SizedBox(height: 10),
      ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Eviction ready'))),
        child: const Text('Evict Lowest Contestant'),
      ),
    ]);
  }
}
