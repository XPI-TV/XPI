import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyBCfEpEWwQFaanqr43Qo31_Giu439AHM9k',
      authDomain: 'xpi-live.firebaseapp.com',
      projectId: 'xpi-live',
      storageBucket: 'xpi-live.firebasestorage.app',
      messagingSenderId: '648505314591',
      appId: '1:648505314591:web:3c26d6882dfc562f2b342a',
    ),
  );
  runApp(const App());
}

const black = Color(0xFF050505);
const card = Color(0xFF151515);
const gold = Color(0xFFFFC400);
const gold2 = Color(0xFFFFE082);

String pic(int i) =>
    'https://randomuser.me/api/portraits/${i.isEven ? 'women' : 'men'}/${20 + i}.jpg';

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: black,
          colorScheme: const ColorScheme.dark(primary: gold, surface: card),
        ),
        home: const Home(),
      );
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int tab = 0;
  final pages = const [World(), Live(), Private(), Admin()];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          backgroundColor: black,
          title: const Text('👑 XPI GOLD',
              style: TextStyle(color: gold, fontWeight: FontWeight.bold, letterSpacing: 1)),
          actions: [
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20)),
              child: const Text('● LIVE'),
            )
          ],
        ),
        body: pages[tab],
        bottomNavigationBar: NavigationBar(
          backgroundColor: const Color(0xFF0D0D0D),
          indicatorColor: gold,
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

Widget goldBox(Widget child) => Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: gold.withOpacity(.45)),
      ),
      child: child,
    );

class World extends StatefulWidget {
  const World({super.key});
  @override
  State<World> createState() => _WorldState();
}

class _WorldState extends State<World> {
  final c = TextEditingController();
  final msgs = [
    ['Amina 🇳🇬', 'Welcome to XPI GOLD! 👑'],
    ['Ahmed 🇦🇪', 'Who will win today? 🔥'],
    ['Sara 🇬🇧', 'Team Amina! ❤️'],
    ['Grace 🇬🇭', 'Prize pool don big o! 💰'],
  ];

  @override
  Widget build(BuildContext context) => Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: goldBox(const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(children: [Text('128,430', style: TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.bold)), Text('Users')]),
              Column(children: [Text('🌍 84', style: TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.bold)), Text('Countries')]),
              Column(children: [Text('₦500K', style: TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.bold)), Text('Prize')]),
            ],
          )),
        ),
        const Text('🌍 WORLD CHAT ROOM', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: gold2)),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: msgs.length,
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(children: [
                CircleAvatar(backgroundImage: NetworkImage(pic(i))),
                const SizedBox(width: 10),
                Expanded(
                  child: goldBox(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(msgs[i][0], style: const TextStyle(color: gold, fontWeight: FontWeight.bold)),
                    Text(msgs[i][1]),
                  ])),
                ),
              ]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(children: [
            Expanded(child: TextField(controller: c, decoration: const InputDecoration(hintText: 'Message world...', border: OutlineInputBorder()))),
            IconButton(
              icon: const Icon(Icons.send, color: gold),
              onPressed: () {
                if (c.text.trim().isEmpty) return;
                setState(() => msgs.add(['You 👑', c.text.trim()]));
                c.clear();
              },
            ),
          ]),
        ),
      ]);
}

class Live extends StatefulWidget {
  const Live({super.key});
  @override
  State<Live> createState() => _LiveState();
}

class _LiveState extends State<Live> {
  final votes = List<int>.generate(20, (i) => 5000 - i * 120);
  int selected = 0;

  @override
  Widget build(BuildContext context) => Column(children: [
        const Padding(
          padding: EdgeInsets.all(10),
          child: Text('🔴 LIVE COMPETITION • 20 STARS',
              style: TextStyle(color: gold, fontSize: 19, fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4, childAspectRatio: .62, crossAxisSpacing: 8, mainAxisSpacing: 8),
            itemCount: 20,
            itemBuilder: (_, i) => GestureDetector(
              onTap: () => setState(() => selected = i),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: selected == i ? gold : Colors.white24, width: 2),
                  image: DecorationImage(image: NetworkImage(pic(i)), fit: BoxFit.cover),
                ),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(4),
                    color: Colors.black87,
                    child: Text('Star ${i + 1}\n❤️ ${votes[i]}',
                        textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: gold2)),
                  ),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: Colors.black), onPressed: () => setState(() => votes[selected]++), child: Text('🗳️ Vote Star ${selected + 1}'))),
            const SizedBox(width: 10),
            Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: Colors.black), onPressed: () => setState(() => votes[selected] += 10), child: const Text('🎁 Gift +10'))),
          ]),
        ),
      ]);
}

class Private extends StatelessWidget {
  const Private({super.key});
  @override
  Widget build(BuildContext context) {
    final names = ['Amina 🇳🇬', 'Sara 🇬🇧', 'Ahmed 🇦🇪', 'Grace 🇬🇭', 'Fatima 🇳🇬', 'John 🇺🇸'];
    return ListView(padding: const EdgeInsets.all(12), children: [
      const Text('🔒 PRIVATE CHAT', style: TextStyle(color: gold, fontSize: 22, fontWeight: FontWeight.bold)),
      const Text('DM + private video call'),
      const SizedBox(height: 12),
      ...List.generate(names.length, (i) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: goldBox(ListTile(
              leading: CircleAvatar(backgroundImage: NetworkImage(pic(i + 3))),
              title: Text(names[i]),
              subtitle: const Text('● Online now', style: TextStyle(color: Colors.green)),
              trailing: const Icon(Icons.videocam, color: gold),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => Dm(name: names[i], img: pic(i + 3)))),
            )),
          )),
    ]);
  }
}

class Dm extends StatefulWidget {
  final String name;
  final String img;
  const Dm({super.key, required this.name, required this.img});
  @override
  State<Dm> createState() => _DmState();
}

class _DmState extends State<Dm> {
  final c = TextEditingController();
  final msgs = ['Hello 👋', 'Welcome to my private room 👑'];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          backgroundColor: black,
          title: Row(children: [CircleAvatar(backgroundImage: NetworkImage(widget.img)), const SizedBox(width: 8), Text(widget.name)]),
          actions: [IconButton(icon: const Icon(Icons.videocam, color: gold), onPressed: () {})],
        ),
        body: Column(children: [
          Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: msgs.length, itemBuilder: (_, i) => Padding(padding: const EdgeInsets.only(bottom: 8), child: goldBox(Text(msgs[i]))))),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(children: [
              Expanded(child: TextField(controller: c, decoration: const InputDecoration(hintText: 'Private message...', border: OutlineInputBorder()))),
              IconButton(icon: const Icon(Icons.send, color: gold), onPressed: () {
                if (c.text.trim().isEmpty) return;
                setState(() => msgs.add('You: ${c.text.trim()}'));
                c.clear();
              }),
            ]),
          ),
        ]),
      );
}

class Admin extends StatefulWidget {
  const Admin({super.key});
  @override
  State<Admin> createState() => _AdminState();
}

class _AdminState extends State<Admin> {
  bool live = true, voting = true;
  int prize = 500000;

  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(14), children: [
        const Text('👑 ADMIN CONTROL', style: TextStyle(color: gold, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 14),
        goldBox(Column(children: [
          const Text('💰 PRIZE POOL'),
          Text('₦$prize', style: const TextStyle(color: gold, fontSize: 34, fontWeight: FontWeight.bold)),
        ])),
        SwitchListTile(title: const Text('🔴 Live Show'), value: live, activeColor: gold, onChanged: (v) => setState(() => live = v)),
        SwitchListTile(title: const Text('🗳️ Voting Open'), value: voting, activeColor: gold, onChanged: (v) => setState(() => voting = v)),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: gold, foregroundColor: Colors.black), onPressed: () => setState(() => prize += 10000), child: const Text('Add ₦10,000 Prize')),
        const SizedBox(height: 10),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.red), onPressed: () {}, child: const Text('Evict Lowest Contestant')),
      ]);
}
