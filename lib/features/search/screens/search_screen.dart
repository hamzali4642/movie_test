import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/search_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../movies/models/movie_model.dart';
import 'search_result_screen.dart';
import '../widgets/genre_card.dart';
import '../widgets/search_result_item.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc(),
      child: const SearchView(),
    );
  }
}

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            return _SearchBar(query: state.query);
          },
        ),
      ),
      body: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state.isEmpty) {
            return const SearchEmptyState();
          } else if (state.searchResults.isNotEmpty) {
            return SearchWithQueryState(
              query: state.query,
              results: state.searchResults.cast<MovieModel>(),
            );
          } else if (state.isSearching) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return SearchWithQueryState(query: state.query);
          }
        },
      ),
    );
  }
}

class _SearchBar extends StatefulWidget {
  final String query;

  const _SearchBar({required this.query});

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  late TextEditingController _textController;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.query);
    _focusNode = FocusNode();
    _focusNode.requestFocus();
  }

  @override
  void didUpdateWidget(_SearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Update controller only if the query changed externally (e.g., cleared)
    if (widget.query != _textController.text) {
      _textController.text = widget.query;
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchBloc = context.read<SearchBloc>();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: _textController,
        focusNode: _focusNode,
        autofocus: true,
        decoration: InputDecoration(
          hintText: 'TV shows, movies and more',
          hintStyle: AppFonts.poppinsRegular(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
          suffixIcon: _textController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: AppColors.textSecondary),
                  onPressed: () {
                    _textController.clear();
                    searchBloc.add(const SearchCleared());
                    _focusNode.requestFocus();
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        style: AppFonts.poppinsRegular(fontSize: 14, color: AppColors.primary),
        onChanged: (value) {
          searchBloc.add(SearchQueryChanged(value));
          // Trigger search when user types (debounced search could be added later)
          if (value.isNotEmpty) {
            searchBloc.add(SearchSubmitted(value));
          }
        },
        onSubmitted: (value) {
          if (value.isNotEmpty) {
            searchBloc.add(SearchSubmitted(value));
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SearchResultScreen(query: value),
              ),
            );
          }
        },
      ),
    );
  }
}

class SearchEmptyState extends StatelessWidget {
  const SearchEmptyState({super.key});

  final List<Map<String, String>> genres = const [
    {
      'name': 'Comedies',
      'image': 'https://via.placeholder.com/150?text=Comedies',
    },
    {'name': 'Crime', 'image': 'https://via.placeholder.com/150?text=Crime'},
    {'name': 'Family', 'image': 'https://via.placeholder.com/150?text=Family'},
    {
      'name': 'Documentaries',
      'image': 'https://via.placeholder.com/150?text=Documentaries',
    },
    {'name': 'Dramas', 'image': 'https://via.placeholder.com/150?text=Dramas'},
    {
      'name': 'Fantasy',
      'image': 'https://via.placeholder.com/150?text=Fantasy',
    },
    {
      'name': 'Holidays',
      'image': 'https://via.placeholder.com/150?text=Holidays',
    },
    {'name': 'Horror', 'image': 'https://via.placeholder.com/150?text=Horror'},
    {'name': 'Sci-Fi', 'image': 'https://via.placeholder.com/150?text=Sci-Fi'},
    {
      'name': 'Thriller',
      'image': 'https://via.placeholder.com/150?text=Thriller',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: genres.length,
        itemBuilder: (context, index) {
          final genre = genres[index];
          return GenreCard(
            genre: genre['name']!,
            color: AppColors.accentBlue,
          );
        },
      ),
    );
  }
}

class SearchWithQueryState extends StatelessWidget {
  final String query;
  final List<MovieModel>? results;

  const SearchWithQueryState({super.key, required this.query, this.results});

  @override
  Widget build(BuildContext context) {
    if (results == null || results!.isEmpty) {
      return Center(
        child: Text(
          'Type to search movies...',
          style: AppFonts.poppinsMedium(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        ),
      );
    }

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Top Results',
                      style: AppFonts.poppinsSemiBold(
                        fontSize: 18,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: results!.length,
                      itemBuilder: (context, index) {
                        final movie = results![index];
                        return SearchResultItem(movie: movie);
                      },
                    ),
                  ],
        ),
      ),
    );
  }
}
