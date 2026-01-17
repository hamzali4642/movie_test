part of 'watch_bloc.dart';

class WatchEvent extends Equatable {
  const WatchEvent();

  @override
  List<Object?> get props => [];
}

class WatchMoviesLoaded extends WatchEvent {
  const WatchMoviesLoaded();
}

class WatchMoviesRefresh extends WatchEvent {
  const WatchMoviesRefresh();
}
