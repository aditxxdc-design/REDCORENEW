
import 'package:flutter/material.dart';

void main() => runApp(const RedwaApp());

const neon = Color(0xFFFF1744);
const bg = Color(0xFF09090D);
const panel = Color(0xFF14141B);
const muted = Color(0xFF92929E);

class RedwaApp extends StatelessWidget {
  const RedwaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'REDWA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: neon,
          secondary: neon,
          surface: panel,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class ChatItem {
  final String name, message, time, initials;
  final int unread;
  const ChatItem(this.name, this.message, this.time, this.initials,
      {this.unread = 0});
}

const chats = [
  ChatItem('Raka', 'Oke, nanti aku kabari.', '22.14', 'RA', unread: 2),
  ChatItem('Dina', 'Foto yang tadi sudah aku kirim', '21.48', 'DI'),
  ChatItem('Tim REDWA', 'Bimo: siap, gas!', '20.32', 'TR', unread: 5),
  ChatItem('Andi', 'Makasih bro 🔥', '19.05', 'AN'),
  ChatItem('Sarah', 'Kita ngobrol besok ya', 'Kemarin', 'SA'),
  ChatItem('Keluarga', 'Ibu: jangan lupa makan', 'Kemarin', 'KL'),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  int tab = 0;
  final search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width > 700;
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            if (wide) _sideRail(),
            Expanded(
              child: Column(
                children: [
                  _header(),
                  if (!wide) _sideTabs(),
                  Expanded(
                    child: wide
                        ? Row(children: [
                            SizedBox(width: 340, child: _chatList()),
                            const VerticalDivider(width: 1, color: Color(0xFF292932)),
                            Expanded(child: _conversation()),
                          ])
                        : tab == 0
                            ? _chatList()
                            : tab == 1
                                ? _simplePage('Pembaruan', Icons.circle_outlined,
                                    'Belum ada pembaruan status.')
                                : tab == 2
                                    ? _simplePage('Komunitas', Icons.groups_outlined,
                                        'Komunitas akan tampil di sini.')
                                    : _simplePage('Pengaturan', Icons.settings_outlined,
                                        'Atur profil dan preferensi REDWA.'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: wide ? null : NavigationBar(
        backgroundColor: panel,
        indicatorColor: neon.withOpacity(.18),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          NavigationDestination(icon: Icon(Icons.circle_outlined), label: 'Status'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), label: 'Komunitas'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Setelan'),
        ],
      ),
    );
  }

  Widget _header() => Container(
    padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
    decoration: const BoxDecoration(
      color: panel,
      border: Border(bottom: BorderSide(color: Color(0xFF292932))),
    ),
    child: Row(children: [
      Container(
        width: 38, height: 38,
        decoration: BoxDecoration(
          color: neon.withOpacity(.13),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: neon.withOpacity(.55)),
        ),
        child: const Icon(Icons.bolt, color: neon),
      ),
      const SizedBox(width: 11),
      const Expanded(child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('REDWA', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, letterSpacing: 2)),
          Text('NEON MESSENGER', style: TextStyle(fontSize: 9, color: muted, letterSpacing: 1.8)),
        ],
      )),
      IconButton(
        tooltip: 'Cari',
        onPressed: () => showSearch(context: context, delegate: ChatSearch()),
        icon: const Icon(Icons.search, color: Colors.white70),
      ),
      IconButton(
        tooltip: 'Menu',
        onPressed: () => _showInfo(),
        icon: const Icon(Icons.more_vert, color: Colors.white70),
      ),
    ]),
  );

  Widget _sideTabs() => Container(
    color: panel,
    child: Row(children: [
      _tabButton('CHAT', 0),
      _tabButton('STATUS', 1),
      _tabButton('KOMUNITAS', 2),
    ]),
  );

  Widget _tabButton(String label, int index) => Expanded(
    child: InkWell(
      onTap: () => setState(() => tab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(
            color: tab == index ? neon : Colors.transparent, width: 2)),
        ),
        child: Center(child: Text(label, style: TextStyle(
          color: tab == index ? neon : muted,
          fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 1))),
      ),
    ),
  );

  Widget _sideRail() => Container(
    width: 68, color: panel,
    child: Column(children: [
      const SizedBox(height: 20),
      const Icon(Icons.bolt, color: neon, size: 30),
      const SizedBox(height: 35),
      IconButton(onPressed: () {}, icon: const Icon(Icons.chat_bubble_outline, color: neon)),
      IconButton(onPressed: () {}, icon: const Icon(Icons.circle_outlined, color: muted)),
      IconButton(onPressed: () {}, icon: const Icon(Icons.groups_outlined, color: muted)),
      const Spacer(),
      IconButton(onPressed: _showInfo, icon: const Icon(Icons.settings_outlined, color: muted)),
      const SizedBox(height: 15),
    ]),
  );

  Widget _chatList() => Column(children: [
    Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: TextField(
        controller: search,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: 'Cari percakapan',
          prefixIcon: const Icon(Icons.search, color: muted),
          filled: true, fillColor: panel,
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
        ),
      ),
    ),
    Expanded(child: ListView(
      children: chats.where((c) => c.name.toLowerCase().contains(search.text.toLowerCase())).map((c) {
        final index = chats.indexOf(c);
        return ListTile(
          onTap: () {
            if (MediaQuery.of(context).size.width > 700) {
              setState(() => selected = index);
            } else {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ChatScreen(chat: c)));
            }
          },
          leading: _avatar(c.initials),
          title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(c.message, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: muted, fontSize: 12)),
          trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(c.time, style: const TextStyle(color: muted, fontSize: 10)),
            if (c.unread > 0) ...[
              const SizedBox(height: 5),
              CircleAvatar(radius: 9, backgroundColor: neon,
                child: Text('${c.unread}', style: const TextStyle(fontSize: 9, color: Colors.white))),
            ],
          ]),
        );
      }).toList(),
    )),
  ]);

  Widget _avatar(String text) => CircleAvatar(
    radius: 24, backgroundColor: neon.withOpacity(.14),
    child: Text(text, style: const TextStyle(color: neon, fontWeight: FontWeight.w800)),
  );

  Widget _conversation() {
    final c = chats[selected];
    return Column(children: [
      ListTile(
        leading: _avatar(c.initials),
        title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Contoh percakapan lokal', style: TextStyle(color: muted, fontSize: 11)),
        trailing: const Icon(Icons.more_vert, color: muted),
      ),
      const Divider(height: 1, color: Color(0xFF292932)),
      const Expanded(child: Center(child: Text('Pilih chat dan mulai buat pesan demo.',
          style: TextStyle(color: muted)))),
      _composer(),
    ]);
  }

  Widget _composer() {
    final controller = TextEditingController();
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(children: [
        Expanded(child: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: 'Ketik pesan demo...',
            filled: true, fillColor: panel,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
          ),
        )),
        const SizedBox(width: 8),
        CircleAvatar(backgroundColor: neon, child: IconButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ini prototipe: pesan belum dikirim ke jaringan.'))),
          icon: const Icon(Icons.send, color: Colors.white, size: 19),
        )),
      ]),
    );
  }

  Widget _simplePage(String title, IconData icon, String message) => Center(
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, color: neon, size: 48),
      const SizedBox(height: 14),
      Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 7),
      Text(message, style: const TextStyle(color: muted)),
    ]),
  );

  void _showInfo() => showDialog(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: panel,
      title: const Text('Tentang REDWA'),
      content: const Text(
        'REDWA adalah prototipe antarmuka pesan lokal. '
        'Aplikasi ini tidak terhubung ke akun WhatsApp dan tidak meminta kode penautan atau OTP. '
        'Untuk WhatsApp, gunakan aplikasi dan WhatsApp Web resmi.',
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context),
          child: const Text('TUTUP', style: TextStyle(color: neon)))],
    ),
  );
}

class ChatScreen extends StatelessWidget {
  final ChatItem chat;
  const ChatScreen({super.key, required this.chat});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: panel,
      title: Row(children: [
        CircleAvatar(backgroundColor: neon.withOpacity(.15),
          child: Text(chat.initials, style: const TextStyle(color: neon))),
        const SizedBox(width: 10),
        Text(chat.name),
      ]),
    ),
    body: Column(children: [
      const Expanded(child: Center(child: Text(
        'Percakapan demo\\nPesan di sini hanya tampilan lokal.',
        textAlign: TextAlign.center, style: TextStyle(color: muted)))),
      Padding(
        padding: const EdgeInsets.all(12),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Ketik pesan demo...',
            filled: true, fillColor: panel,
            suffixIcon: const Icon(Icons.send, color: neon),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
          ),
        ),
      ),
    ]),
  );
}

class ChatSearch extends SearchDelegate<String> {
  @override
  String get searchFieldLabel => 'Cari chat';
  @override
  ThemeData appBarTheme(BuildContext context) => Theme.of(context).copyWith(
    appBarTheme: const AppBarTheme(backgroundColor: panel),
    inputDecorationTheme: const InputDecorationTheme(hintStyle: TextStyle(color: muted)),
  );
  @override
  List<Widget> buildActions(BuildContext context) => [
    IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))
  ];
  @override
  Widget buildLeading(BuildContext context) => IconButton(
    onPressed: () => close(context, ''), icon: const Icon(Icons.arrow_back));
  @override
  Widget buildResults(BuildContext context) => _results();
  @override
  Widget buildSuggestions(BuildContext context) => _results();
  Widget _results() {
    final matches = chats.where((c) => c.name.toLowerCase().contains(query.toLowerCase())).toList();
    return ListView(children: matches.map((c) => ListTile(
      leading: CircleAvatar(backgroundColor: neon.withOpacity(.15),
        child: Text(c.initials, style: const TextStyle(color: neon))),
      title: Text(c.name), subtitle: Text(c.message),
    )).toList());
  }
}
