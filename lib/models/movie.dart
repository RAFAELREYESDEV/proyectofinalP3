import 'dart:convert';

class Movie {
  bool adult;
  String? backdropPath;
  List<int> genreIds;
  int id;
  String originalLanguage;
  String originalTitle;
  String overview;
  double popularity;
  String? posterPath;
  String? releaseDate;
  String title;
  bool video;
  double voteAverage;
  int voteCount;

  Movie({
    required this.adult,
    this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    this.posterPath,
    this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  String get fullPosterImg {
    if (posterPath != null && posterPath != '') {
      return 'https://image.tmdb.org/t/p/w500$posterPath';
    }
    return 'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg';
  }

  String get fullBackdropImg {
    if (backdropPath != null && backdropPath != '') {
      return 'https://image.tmdb.org/t/p/w500$backdropPath';
    }
    return fullPosterImg;
  }

  factory Movie.fromJson(String str) => Movie.fromMap(json.decode(str));

  factory Movie.fromMap(Map<String, dynamic> json) => Movie(
        adult: json['adult'] ?? false,
        backdropPath: json['backdrop_path'],
        genreIds: json['genre_ids'] == null
            ? []
            : List<int>.from(json['genre_ids'].map((x) => x)),
        id: json['id'] ?? 0,
        originalLanguage: json['original_language'] ?? '',
        originalTitle: json['original_title'] ?? '',
        overview: (json['overview'] == null || json['overview'] == '')
            ? 'Sinopsis no disponible.'
            : json['overview'],
        popularity: json['popularity']?.toDouble() ?? 0.0,
        posterPath: json['poster_path'],
        releaseDate: json['release_date'],
        title: json['title'] ?? 'Sin título',
        video: json['video'] ?? false,
        voteAverage: json['vote_average']?.toDouble() ?? 0.0,
        voteCount: json['vote_count'] ?? 0,
      );
}
