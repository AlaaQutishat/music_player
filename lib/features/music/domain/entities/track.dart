import 'package:equatable/equatable.dart';

class Track extends Equatable {
  final String title;
  final String artist;
  final String imageUrl;
  final String previewUrl;

  const Track({
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.previewUrl,
  });

  @override
  List<Object?> get props => [title, artist, imageUrl, previewUrl];
}
