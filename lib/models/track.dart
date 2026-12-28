class Track {
  const Track({
    required this.id,
    required this.title,
    required this.artist,
    this.coverUrl,
    this.audioUrl,
  });

  final String id;
  final String title;
  final String artist;
  final String? coverUrl;
  final String? audioUrl;

  factory Track.fromMap(Map<String, dynamic> map) => Track(
        id: map['id']?.toString() ?? '',
        title: map['title']?.toString() ?? 'Без названия',
        artist: map['artist_name']?.toString() ?? 'Неизвестный артист',
        coverUrl: map['cover_url']?.toString(),
        audioUrl: map['audio_url']?.toString(),
      );
}
