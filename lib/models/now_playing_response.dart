import 'dart:convert';
import 'package:cinewave_app/models/models.dart';

class NowPlayingResponse {
  Dates? dates;
  int page;
  List<Movie> movies;
  int totalPages;
  int totalResults;

  NowPlayingResponse({
    this.dates,
    required this.page,
    required this.movies,
    required this.totalPages,
    required this.totalResults,
  });

  factory NowPlayingResponse.fromJson(String str) =>
      NowPlayingResponse.fromMap(json.decode(str));

  factory NowPlayingResponse.fromMap(Map<String, dynamic> json) =>
      NowPlayingResponse(
        dates: json['dates'] == null ? null : Dates.fromMap(json['dates']),
        page: json['page'] ?? 1,
        movies: json['results'] == null
            ? []
            : List<Movie>.from(json['results'].map((x) => Movie.fromMap(x))),
        totalPages: json['total_pages'] ?? 1,
        totalResults: json['total_results'] ?? 0,
      );
}

class Dates {
  String maximum;
  String minimum;

  Dates({
    required this.maximum,
    required this.minimum,
  });

  factory Dates.fromJson(String str) => Dates.fromMap(json.decode(str));

  factory Dates.fromMap(Map<String, dynamic> json) => Dates(
        maximum: json['maximum'] ?? '',
        minimum: json['minimum'] ?? '',
      );
}
