part of 'movie_details_bloc.dart';

class MovieDetailsState extends Equatable {
  final String? movieId;
  final MovieModel? movie;
  final bool isLoading;
  final String? errorMessage;

  const MovieDetailsState({
    this.movieId,
    this.movie,
    this.isLoading = false,
    this.errorMessage,
  });

  MovieDetailsState copyWith({
    String? movieId,
    MovieModel? movie,
    bool? isLoading,
    String? errorMessage,
  }) {
    return MovieDetailsState(
      movieId: movieId ?? this.movieId,
      movie: movie ?? this.movie,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [movieId, movie, isLoading, errorMessage];
}
