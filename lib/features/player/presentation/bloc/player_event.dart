part of 'player_bloc.dart';

abstract class PlayerEvent extends Equatable {
  const PlayerEvent();

  @override
  List<Object> get props => [];
}

class LoadTrack extends PlayerEvent {
  final String title;
  final String artist;
  final String imageUrl;
  final String previewUrl;

  const LoadTrack({
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.previewUrl,
  });

  @override
  List<Object> get props => [title, artist, imageUrl, previewUrl];
}

class TogglePlayPause extends PlayerEvent {}

class PlaybackCompleted extends PlayerEvent {}

class SeekTo extends PlayerEvent {
  final double position;

  const SeekTo(this.position);

  @override
  List<Object> get props => [position];
}
