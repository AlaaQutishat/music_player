part of 'player_bloc.dart';

enum PlayerStatus { initial, playing, paused }

class PlayerState extends Equatable {
  final PlayerStatus status;
  final String title;
  final String artist;
  final String imageUrl;
  final String previewUrl;
  final double duration;
  final double position;

  const PlayerState({
    this.status = PlayerStatus.initial,
    this.title = '',
    this.artist = '',
    this.imageUrl = '',
    this.previewUrl = '',
    this.duration = 30.0, // Preview is usually 30s
    this.position = 0.0,
  });

  PlayerState copyWith({
    PlayerStatus? status,
    String? title,
    String? artist,
    String? imageUrl,
    String? previewUrl,
    double? duration,
    double? position,
  }) {
    return PlayerState(
      status: status ?? this.status,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      imageUrl: imageUrl ?? this.imageUrl,
      previewUrl: previewUrl ?? this.previewUrl,
      duration: duration ?? this.duration,
      position: position ?? this.position,
    );
  }

  @override
  List<Object> get props => [status, title, artist, imageUrl, previewUrl, duration, position];
}
