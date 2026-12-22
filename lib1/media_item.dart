enum MediaType { film, dizi, belgesel, spor }

enum WatchStatus { izleyecegim, izledim }

extension MediaTypeLabel on MediaType {
  String get label => const ['Film', 'Dizi', 'Belgesel', 'Spor'][index];
}

extension WatchStatusLabel on WatchStatus {
  String get label => const ['İzleyeceğim', 'İzledim'][index];
}

class MediaItem {
  final int id, year;
  final String title, category, overview;
  final MediaType type;
  final double rating;
  const MediaItem(this.id, this.title, this.type, this.category, this.year,
      this.rating, this.overview);
}

class WatchEntry {
  WatchStatus status;
  int stars = 0;
  String note = '';
  WatchEntry(this.status);
}
