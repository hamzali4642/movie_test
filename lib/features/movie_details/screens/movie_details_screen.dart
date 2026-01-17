import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/movie_details_bloc.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';
import '../../../core/widgets/app_button.dart';
import '../../booking_slot/screens/booking_slot_screen.dart';

class MovieDetailsScreen extends StatelessWidget {
  final String movieId;

  const MovieDetailsScreen({super.key, required this.movieId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MovieDetailsBloc()..add(MovieDetailsLoaded(movieId)),
      child: const MovieDetailsView(),
    );
  }
}

class MovieDetailsView extends StatelessWidget {
  const MovieDetailsView({super.key});

  final List<String> genres = const [
    'Action',
    'Thriller',
    'Science',
    'Fiction',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Watch',
          style: AppFonts.poppinsSemiBold(fontSize: 18, color: Colors.white),
        ),
      ),
      body: BlocBuilder<MovieDetailsBloc, MovieDetailsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.errorMessage != null || state.movie == null) {
            return Center(
              child: Text(
                'Error loading movie details',
                style: AppFonts.poppinsMedium(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
            );
          }

          final movie = state.movie!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Movie Banner
                Stack(
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      width: double.infinity,
                      child: movie.backdropUrl.isNotEmpty
                          ? Image.network(
                              movie.backdropUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: AppColors.divider,
                                  child: Center(
                                    child: Icon(
                                      Icons.movie,
                                      size: 64,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                );
                              },
                            )
                          : Container(
                              color: AppColors.divider,
                              child: Center(
                                child: Icon(
                                  Icons.movie,
                                  size: 64,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                    ),
                    // Gradient overlay
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.7),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Title, date and buttons overlay
                    Positioned(
                      bottom: 40,
                      left: 0,
                      right: 0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            movie.title,
                            textAlign: TextAlign.center,
                            style: AppFonts.poppinsBold(
                              fontSize: 28,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'In Theaters ${_formatReleaseDate(movie.releaseDate)}',
                            textAlign: TextAlign.center,
                            style: AppFonts.poppinsRegular(
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Action Buttons - Vertically Stacked
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 80.0,
                            ),
                            child: Column(
                              children: [
                                AppButton(
                                  text: 'Get Tickets',
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => BookingSlotScreen(
                                          movieId: movie.id.toString(),
                                          movieTitle: movie.title,
                                          releaseDate:
                                              'In Theaters ${_formatReleaseDate(movie.releaseDate)}',
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 12),
                                AppButton(
                                  text: 'Watch Trailer',
                                  type: AppButtonType.stroke,
                                  icon: Icons.play_circle_outline,
                                  onPressed: () {
                                    
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Genres
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Genres',
                        style: AppFonts.poppinsSemiBold(
                          fontSize: 18,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: genres.map((genre) {
                          final colors = [
                            AppColors.accentTeal,
                            AppColors.accentPink,
                            AppColors.accentPurple,
                            AppColors.accentGold,
                          ];
                          final index = genres.indexOf(genre) % colors.length;
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: colors[index],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              genre,
                              style: AppFonts.poppinsMedium(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                // Overview
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 32.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Overview',
                        style: AppFonts.poppinsSemiBold(
                          fontSize: 18,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        movie.overview,
                        style: AppFonts.poppins(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatReleaseDate(String? date) {
    if (date == null || date.isEmpty) return 'TBA';
    try {
      final parsed = DateTime.parse(date);
      final months = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ];
      return '${months[parsed.month - 1]} ${parsed.day}, ${parsed.year}';
    } catch (e) {
      return date;
    }
  }
}
