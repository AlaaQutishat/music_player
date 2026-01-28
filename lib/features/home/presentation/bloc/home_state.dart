part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  final HomeStatus status;
  final String selectedGenre;
  final List<Track> freshDrops;
  final List<Track> topPicks;
  final List<Track> hiddenGems;

  const HomeState({
    this.status = HomeStatus.initial,
    this.selectedGenre = 'Trending Now',
    this.freshDrops = const [],
    this.topPicks = const [],
    this.hiddenGems = const [],
  });

  HomeState copyWith({
    HomeStatus? status,
    String? selectedGenre,
    List<Track>? freshDrops,
    List<Track>? topPicks,
    List<Track>? hiddenGems,
  }) {
    return HomeState(
      status: status ?? this.status,
      selectedGenre: selectedGenre ?? this.selectedGenre,
      freshDrops: freshDrops ?? this.freshDrops,
      topPicks: topPicks ?? this.topPicks,
      hiddenGems: hiddenGems ?? this.hiddenGems,
    );
  }

  @override
  List<Object> get props => [status, selectedGenre, freshDrops, topPicks, hiddenGems];
}
