import 'package:flutter/material.dart';

class StudioScreen extends StatelessWidget {
  const StudioScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Студия автора')),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      const Text('Твоя музыка заслуживает быть услышанной.', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      const Text('Здесь будет кабинет артиста: загрузка аудио и обложки, оформление релиза, статус публикации и статистика.', style: TextStyle(color: Colors.white70)),
      const SizedBox(height: 22),
      _item(Icons.upload_file, 'Загрузить трек', 'Аудиофайл и обложка'),
      _item(Icons.library_music_outlined, 'Мои релизы', 'Черновики и опубликованные работы'),
      _item(Icons.analytics_outlined, 'Статистика', 'Прослушивания и реакции'),
      const SizedBox(height: 12),
      const Text('Демо-экран. Публикация станет доступна после подключения авторизации, хранилища и серверной проверки прав на контент.', style: TextStyle(color: Colors.white54, fontSize: 12)),
    ]),
  );
  Widget _item(IconData icon, String title, String subtitle) => Card(
    color: const Color(0xFF19171D),
    child: ListTile(leading: Icon(icon), title: Text(title), subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_right)),
  );
}
