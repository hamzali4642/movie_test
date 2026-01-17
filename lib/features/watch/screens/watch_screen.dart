import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/widgets/app_button.dart';
import '../../search/screens/search_screen.dart';
import '../bloc/watch_bloc.dart';
import '../widgets/movie_card.dart';

class WatchScreen extends StatelessWidget {
  const WatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WatchBloc()..add(const WatchMoviesLoaded()),
      child: const WatchView(),
    );
  }
}

class WatchView extends StatelessWidget {
  const WatchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Watch',
          style: AppFonts.poppinsSemiBold(
            fontSize: 18,
            color: AppColors.primary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<WatchBloc, WatchState>(
        builder: (context, state) {
          if (state.status == WatchStatus.initial ||
              state.status == WatchStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == WatchStatus.failure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error loading movies',
                    style: AppFonts.poppinsMedium(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    text: 'Retry',
                    isFullWidth: false,
                    onPressed: () {
                      context.read<WatchBloc>().add(const WatchMoviesRefresh());
                    },
                  ),
                ],
              ),
            );
          }

          if (state.movies.isEmpty) {
            return Center(
              child: Text(
                'No movies found',
                style: AppFonts.poppinsMedium(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<WatchBloc>().add(const WatchMoviesRefresh());
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.hasReachedMax
                  ? state.movies.length
                  : state.movies.length + 1,
              itemBuilder: (context, index) {
                if (index >= state.movies.length) {
                  context.read<WatchBloc>().add(const WatchMoviesLoaded());
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final movie = state.movies[index];
                return MovieCard(movie: movie);
              },
            ),
          );
        },
      ),
    );
  }
}
