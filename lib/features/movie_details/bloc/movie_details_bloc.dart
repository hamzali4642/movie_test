import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../core/api/movie_api_service.dart';
import '../../movies/models/movie_model.dart';

part 'movie_details_event.dart';
part 'movie_details_state.dart';

class MovieDetailsBloc extends Bloc<MovieDetailsEvent, MovieDetailsState> {
  final MovieApiService _movieApiService;

  MovieDetailsBloc({MovieApiService? movieApiService})
      : _movieApiService = movieApiService ?? MovieApiService(),
        super(const MovieDetailsState()) {
    on<MovieDetailsLoaded>(_onMovieDetailsLoaded);
  }

  Future<void> _onMovieDetailsLoaded(
    MovieDetailsLoaded event,
    Emitter<MovieDetailsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    try {
      final movie = await _movieApiService.getMovieDetails(movieId: event.movieId);
      emit(state.copyWith(
        movieId: event.movieId,
        movie: movie,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }
}
