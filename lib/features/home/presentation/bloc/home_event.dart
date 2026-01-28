part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadHomeContent extends HomeEvent {}

class SelectGenre extends HomeEvent {
  final String genre;

  const SelectGenre(this.genre);

  @override
  List<Object> get props => [genre];
}
