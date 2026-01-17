part of 'watch_bloc.dart';

enum WatchStatus { initial, loading, success, failure }

class WatchState extends Equatable {
  final WatchStatus status;
  final List<MovieModel> movies;
  final int currentPage;
  final bool hasReachedMax;
  final String? errorMessage;

  const WatchState({
    this.status = WatchStatus.initial,
    this.movies = const [],
    this.currentPage = 0,
    this.hasReachedMax = false,
    this.errorMessage,
  });

  WatchState copyWith({
    WatchStatus? status,
    List<MovieModel>? movies,
    int? currentPage,
    bool? hasReachedMax,
    String? errorMessage,
  }) {
    return WatchState(
      status: status ?? this.status,
      movies: movies ?? this.movies,
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, movies, currentPage, hasReachedMax, errorMessage];
}
