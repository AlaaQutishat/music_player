import '../../domain/entities/track.dart';

class TrackModel extends Track {
  const TrackModel({
    required super.title,
    required super.artist,
    required super.imageUrl,
    required super.previewUrl,
  });

  factory TrackModel.fromJson(Map<String, dynamic> json) {
    // Get high res image by replacing 100x100 with 600x600
    String artworkUrl = json['artworkUrl100'] ?? '';
    artworkUrl = artworkUrl.replaceAll('100x100', '600x600');

    return TrackModel(
      title: json['trackName']?.toString() ?? 'Unknown Title',
      artist: json['artistName']?.toString() ?? 'Unknown Artist',
      imageUrl: artworkUrl,
      previewUrl: json['previewUrl']?.toString() ?? '',
    );
  }
}
