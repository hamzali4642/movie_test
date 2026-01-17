import 'package:equatable/equatable.dart';
import 'movie_model.dart';

class UpcomingMoviesResponse extends Equatable {
  final Dates? dates;
  final int page;
  final List<MovieModel> results;
  final int totalPages;
  final int totalResults;

  const UpcomingMoviesResponse({
    this.dates,
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory UpcomingMoviesResponse.fromJson(Map<String, dynamic> json) {
    return UpcomingMoviesResponse(
      dates: json['dates'] != null ? Dates.fromJson(json['dates']) : null,
      page: json['page'] ?? 1,
      results: (json['results'] as List<dynamic>?)
              ?.map((item) => MovieModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      totalPages: json['total_pages'] ?? 0,
      totalResults: json['total_results'] ?? 0,
    );
  }

  @override
  List<Object?> get props => [dates, page, results, totalPages, totalResults];
}

class Dates extends Equatable {
  final String maximum;
  final String minimum;

  const Dates({
    required this.maximum,
    required this.minimum,
  });

  factory Dates.fromJson(Map<String, dynamic> json) {
    return Dates(
      maximum: json['maximum'] ?? '',
      minimum: json['minimum'] ?? '',
    );
  }

  @override
  List<Object?> get props => [maximum, minimum];
}
