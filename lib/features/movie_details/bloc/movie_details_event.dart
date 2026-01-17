part of 'movie_details_bloc.dart';

class MovieDetailsEvent extends Equatable {
  const MovieDetailsEvent();

  @override
  List<Object?> get props => [];
}

class MovieDetailsLoaded extends MovieDetailsEvent {
  final String movieId;

  const MovieDetailsLoaded(this.movieId);

  @override
  List<Object?> get props => [movieId];
}
