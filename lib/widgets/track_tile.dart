import 'package:flutter/material.dart';

class TrackTile extends StatelessWidget {
  const TrackTile({super.key, required this.title, required this.artist, required this.icon});
  final String title;
  final String artist;
  final IconData icon;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: const EdgeInsets.symmetric(vertical: 3),
    leading: Container(width: 48, height: 48, decoration: BoxDecoration(color: const Color(0xFF29252F), borderRadius: BorderRadius.circular(10)), child: Icon(icon)),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
    subtitle: Text(artist),
    trailing: const Icon(Icons.more_vert),
  );
}
