import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Профиль')),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const SizedBox(height: 16),
      const Center(child: CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48))),
      const SizedBox(height: 14),
      const Center(child: Text('Твой профиль', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
      const Center(child: Text('@username · демо', style: TextStyle(color: Colors.white60))),
      const SizedBox(height: 24),
      const Card(color: Color(0xFF19171D), child: Column(children: [
        ListTile(leading: Icon(Icons.edit_outlined), title: Text('Редактировать профиль')),
        Divider(height: 1),
        ListTile(leading: Icon(Icons.favorite_border), title: Text('Понравившиеся треки')),
        Divider(height: 1),
        ListTile(leading: Icon(Icons.settings_outlined), title: Text('Настройки')),
      ])),
      const SizedBox(height: 12),
      const Text('Профиль пока демонстрационный. Регистрация и сохранение данных появятся после подключения backend.', style: TextStyle(color: Colors.white54, fontSize: 12)),
    ]),
  );
}
