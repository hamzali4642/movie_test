import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../movies/models/movie_model.dart';
import '../bloc/search_bloc.dart';
import '../widgets/search_result_item.dart';

class SearchResultScreen extends StatelessWidget {
  final String query;

  const SearchResultScreen({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchBloc()..add(SearchSubmitted(query)),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primary),
            onPressed: () => Navigator.pop(context),
          ),
          title: BlocBuilder<SearchBloc, SearchState>(
            builder: (context, state) {
              return Text(
                '${state.totalResults} Results Found',
                style: AppFonts.poppinsSemiBold(
                  fontSize: 18,
                  color: AppColors.primary,
                ),
              );
            },
          ),
        ),
        body: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            if (state.isSearching) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.errorMessage != null) {
              return Center(
                child: Text(
                  'Error: ${state.errorMessage}',
                  style: AppFonts.poppinsMedium(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
              );
            }

            final results = state.searchResults.cast<MovieModel>();

            if (results.isEmpty) {
              return Center(
                child: Text(
                  'No results found',
                  style: AppFonts.poppinsMedium(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final movie = results[index];
                return SearchResultItem(movie: movie);
              },
            );
          },
        ),
      ),
    );
  }
}
