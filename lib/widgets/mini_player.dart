import 'package:flutter/material.dart';

class MiniPlayer extends StatefulWidget {
  const MiniPlayer({super.key});
  @override
  State<MiniPlayer> createState() => _MiniPlayerState();
}

class _MiniPlayerState extends State<MiniPlayer> {
  bool playing = false;
  @override
  Widget build(BuildContext context) => Container(
    height: 70,
    margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
    padding: const EdgeInsets.symmetric(horizontal: 12),
    decoration: BoxDecoration(color: const Color(0xFF29252F), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white12)),
    child: Row(children: [
      Container(width: 44, height: 44, decoration: BoxDecoration(color: const Color(0xFF51436B), borderRadius: BorderRadius.circular(9)), child: const Icon(Icons.music_note)),
      const SizedBox(width: 11),
      const Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Только твоим', style: TextStyle(fontWeight: FontWeight.bold)),
        Text('KVEL · демо', style: TextStyle(fontSize: 12, color: Colors.white60)),
      ])),
      IconButton(onPressed: () => setState(() => playing = !playing), icon: Icon(playing ? Icons.pause : Icons.play_arrow)),
    ]),
  );
}
