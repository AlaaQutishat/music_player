import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_session/audio_session.dart';

part 'player_event.dart';
part 'player_state.dart';

class PlayerBloc extends Bloc<PlayerEvent, PlayerState> {
  final AudioPlayer _audioPlayer;
  StreamSubscription? _positionSubscription;
  StreamSubscription? _playerStateSubscription;

  PlayerBloc() : _audioPlayer = AudioPlayer(), super(const PlayerState()) {
    on<LoadTrack>(_onLoadTrack);
    on<TogglePlayPause>(_onTogglePlayPause);
    on<PlaybackCompleted>(_onPlaybackCompleted);
    on<SeekTo>(_onSeekTo);
    on<SeekToInternal>(_onSeekToInternal);

    _positionSubscription = _audioPlayer.positionStream.listen((position) {
      add(SeekToInternal(position: position.inSeconds.toDouble()));
    });

    _playerStateSubscription = _audioPlayer.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        add(PlaybackCompleted());
      }
    });
    _initAudioSession();
  }

  Future<void> _initAudioSession() async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());
  }

  Future<void> _onLoadTrack(LoadTrack event, Emitter<PlayerState> emit) async {
    try {
      emit(state.copyWith(
        status: PlayerStatus.playing,
        title: event.title,
        artist: event.artist,
        imageUrl: event.imageUrl,
        previewUrl: event.previewUrl,
        position: 0.0,
      ));

      if (event.previewUrl.isNotEmpty) {
        await _audioPlayer.setUrl(event.previewUrl);
        await _audioPlayer.play();
      }
    } catch (e) {
      print("Error loading track: $e");
    }
  }

  void _onTogglePlayPause(TogglePlayPause event, Emitter<PlayerState> emit) {
    if (state.status == PlayerStatus.playing) {
      _audioPlayer.pause();
      emit(state.copyWith(status: PlayerStatus.paused));
    } else {
      if (_audioPlayer.processingState == ProcessingState.completed) {
        _audioPlayer.seek(Duration.zero);
      }
      _audioPlayer.play();
      emit(state.copyWith(status: PlayerStatus.playing));
    }
  }

  Future<void> _onPlaybackCompleted(PlaybackCompleted event, Emitter<PlayerState> emit) async {
    await _audioPlayer.pause();
    await _audioPlayer.seek(Duration.zero);
    emit(state.copyWith(status: PlayerStatus.paused, position: 0));
  }

  void _onSeekTo(SeekTo event, Emitter<PlayerState> emit) {
    _audioPlayer.seek(Duration(seconds: event.position.toInt()));
    emit(state.copyWith(position: event.position));
  }

  void _onSeekToInternal(SeekToInternal event, Emitter<PlayerState> emit) {
    emit(state.copyWith(position: event.position));
  }

  @override
  Future<void> close() {
    _positionSubscription?.cancel();
    _playerStateSubscription?.cancel();
    _audioPlayer.dispose();
    return super.close();
  }
}

class SeekToInternal extends PlayerEvent {
  final double position;
  const SeekToInternal({required this.position});
  @override
  List<Object> get props => [position];
}
