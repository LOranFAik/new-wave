import 'package:flutter/material.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Сообщения')),
    body: const Center(child: Padding(
      padding: EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.forum_outlined, size: 54, color: Colors.white70),
        SizedBox(height: 16),
        Text('Твоё общение — здесь', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text('Личные сообщения и диалоги между слушателями и артистами подключим на серверном этапе.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
      ]),
    )),
  );
}
