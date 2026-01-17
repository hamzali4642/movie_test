import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../core/api/movie_api_service.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final MovieApiService _movieApiService;

  SearchBloc({MovieApiService? movieApiService})
    : _movieApiService = movieApiService ?? MovieApiService(),
      super(const SearchState(query: '')) {
    on<SearchQueryChanged>(_onQueryChanged);
    on<SearchSubmitted>(_onSearchSubmitted);
    on<SearchCleared>(_onSearchCleared);
  }

  void _onQueryChanged(SearchQueryChanged event, Emitter<SearchState> emit) {
    if (event.query.isEmpty) {
      emit(
        state.copyWith(
          query: event.query,
          searchResults: [],
          isSearching: false,
        ),
      );
    } else {
      emit(state.copyWith(query: event.query));
    }
  }

  Future<void> _onSearchSubmitted(
    SearchSubmitted event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(state.copyWith(isSearching: false, searchResults: []));
      return;
    }

    emit(state.copyWith(isSearching: true, query: event.query));

    try {
      final response = await _movieApiService.searchMovies(query: event.query);
      emit(
        state.copyWith(
          isSearching: false,
          searchResults: response.results,
          totalResults: response.totalResults,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isSearching: false, errorMessage: e.toString()));
    }
  }

  void _onSearchCleared(SearchCleared event, Emitter<SearchState> emit) {
    emit(const SearchState(query: ''));
  }
}
