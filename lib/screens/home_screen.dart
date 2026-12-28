import 'package:flutter/material.dart';
import '../widgets/mini_player.dart';
import '../widgets/track_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NEW WAVE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 110),
        children: [
          const Text('МУЗЫКА НЕЗАВИСИМЫХ АРТИСТОВ', style: TextStyle(color: Colors.white60, fontSize: 11, letterSpacing: 1.4)),
          const SizedBox(height: 8),
          const Text('Открывай новую волну.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w800)),
          const SizedBox(height: 22),
          Container(
            height: 170,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(colors: [Color(0xFF51436B), Color(0xFF211D2A)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.graphic_eq, size: 38),
              Spacer(),
              Text('ТВОЙ ЗВУК. ТВОИ ПРАВИЛА.', style: TextStyle(fontSize: 11, letterSpacing: 1.2)),
              SizedBox(height: 5),
              Text('Слушай. Создавай. Делись.', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            ]),
          ),
          const SizedBox(height: 26),
          const Text('Подборка NEW WAVE', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const TrackTile(title: 'Первый сигнал', artist: 'NEW WAVE · демо', icon: Icons.music_note),
          const TrackTile(title: 'Только твоим', artist: 'KVEL · демо-карточка', icon: Icons.album_outlined),
          const SizedBox(height: 20),
          const Text('Лента сообщества', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _post('KVEL', 'Только твоим', 'Карточка будущего релиза. Загрузка настоящего аудио появится после подключения сервера.'),
          _post('NEW WAVE', 'Здесь начинается новая волна', 'Публикации артистов, новости и музыкальные открытия будут собраны в одной ленте.'),
        ],
      ),
      bottomSheet: const MiniPlayer(),
    );
  }

  Widget _post(String author, String title, String body) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: const Color(0xFF19171D), borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const CircleAvatar(radius: 16, child: Icon(Icons.person, size: 17)), const SizedBox(width: 9), Text(author, style: const TextStyle(fontWeight: FontWeight.bold))]),
      const SizedBox(height: 12),
      Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Text(body, style: const TextStyle(color: Colors.white70)),
      const SizedBox(height: 12),
      const Row(children: [Icon(Icons.favorite_border, size: 19), SizedBox(width: 18), Icon(Icons.mode_comment_outlined, size: 19), SizedBox(width: 18), Icon(Icons.share_outlined, size: 19)]),
    ]),
  );
}
