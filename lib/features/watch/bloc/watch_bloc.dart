import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../core/api/movie_api_service.dart';
import '../../movies/models/movie_model.dart';

part 'watch_event.dart';
part 'watch_state.dart';

class WatchBloc extends Bloc<WatchEvent, WatchState> {
  final MovieApiService _movieApiService;

  WatchBloc({MovieApiService? movieApiService})
      : _movieApiService = movieApiService ?? MovieApiService(),
        super(const WatchState()) {
    on<WatchMoviesLoaded>(_onMoviesLoaded);
    on<WatchMoviesRefresh>(_onMoviesRefresh);
  }

  Future<void> _onMoviesLoaded(
    WatchMoviesLoaded event,
    Emitter<WatchState> emit,
  ) async {
    if (state.hasReachedMax) return;

    try {
      if (state.status == WatchStatus.initial) {
        emit(state.copyWith(status: WatchStatus.loading));
      }

      final response = await _movieApiService.getUpcomingMovies(
        page: state.currentPage + 1,
      );

      emit(
        state.copyWith(
          status: WatchStatus.success,
          movies: List.of(state.movies)..addAll(response.results),
          currentPage: response.page,
          hasReachedMax: response.page >= response.totalPages,
        ),
      );
    } catch (e) {
      emit(state.copyWith(
        status: WatchStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onMoviesRefresh(
    WatchMoviesRefresh event,
    Emitter<WatchState> emit,
  ) async {
    emit(const WatchState());
    add(const WatchMoviesLoaded());
  }
}
