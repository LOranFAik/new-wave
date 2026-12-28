import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Поиск')),
    body: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        TextField(
          decoration: InputDecoration(
            hintText: 'Артисты, треки, релизы',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: const Color(0xFF19171D),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Ищи свою новую волну', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Поиск подключим к каталогу артистов и треков после настройки сервера.', style: TextStyle(color: Colors.white60)),
      ]),
    ),
  );
}
