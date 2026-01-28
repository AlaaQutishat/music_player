import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../music/domain/entities/track.dart';
import '../../../music/domain/repositories/music_repository.dart';


part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final MusicRepository _musicRepository;

  HomeBloc({required MusicRepository musicRepository})
      : _musicRepository = musicRepository,
        super(const HomeState()) {
    on<LoadHomeContent>(_onLoadHomeContent);
    on<SelectGenre>(_onSelectGenre);
  }

  Future<void> _onLoadHomeContent(
      LoadHomeContent event,
      Emitter<HomeState> emit,
      ) async {
    emit(state.copyWith(status: HomeStatus.loading));

    try {
      // Fetch data concurrently
      final results = await Future.wait([
        _musicRepository.searchMusic('trending music'),
        _musicRepository.searchMusic('top hits'),
        _musicRepository.searchMusic('undiscovered'),
      ]);

      emit(state.copyWith(
        status: HomeStatus.success,
        freshDrops: results[0],
        topPicks: results[1],
        hiddenGems: results[2],
      ));
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.failure));
    }
  }

  void _onSelectGenre(
      SelectGenre event,
      Emitter<HomeState> emit,
      ) async {
    emit(state.copyWith(selectedGenre: event.genre, status: HomeStatus.loading));
    try {

      final genreResults = await _musicRepository.searchMusic(event.genre);
      emit(state.copyWith(
        status: HomeStatus.success,
        freshDrops: genreResults,
      ));
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.failure));
    }
  }
}
