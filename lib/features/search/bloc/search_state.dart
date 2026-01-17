part of 'search_bloc.dart';

class SearchState extends Equatable {
  final String query;
  final bool isSearching;
  final List<dynamic> searchResults;
  final int totalResults;
  final String? errorMessage;

  const SearchState({
    required this.query,
    this.isSearching = false,
    this.searchResults = const [],
    this.totalResults = 0,
    this.errorMessage,
  });

  bool get hasQuery => query.isNotEmpty;
  bool get isEmpty => query.isEmpty;

  SearchState copyWith({
    String? query,
    bool? isSearching,
    List<dynamic>? searchResults,
    int? totalResults,
    String? errorMessage,
  }) {
    return SearchState(
      query: query ?? this.query,
      isSearching: isSearching ?? this.isSearching,
      searchResults: searchResults ?? this.searchResults,
      totalResults: totalResults ?? this.totalResults,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    query,
    isSearching,
    searchResults,
    totalResults,
    errorMessage,
  ];
}
