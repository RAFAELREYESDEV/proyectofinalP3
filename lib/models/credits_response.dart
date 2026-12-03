import 'dart:convert';

class CreditsResponse {
  int id;
  List<Cast> cast;

  CreditsResponse({
    required this.id,
    required this.cast,
  });

  factory CreditsResponse.fromJson(String str) =>
      CreditsResponse.fromMap(json.decode(str));

  factory CreditsResponse.fromMap(Map<String, dynamic> json) => CreditsResponse(
        id: json['id'] ?? 0,
        cast: json['cast'] == null
            ? []
            : List<Cast>.from(json['cast'].map((x) => Cast.fromMap(x))),
      );
}

class Cast {
  int id;
  String name;
  String originalName;
  double popularity;
  String? profilePath;
  String? character;
  String creditId;

  Cast({
    required this.id,
    required this.name,
    required this.originalName,
    required this.popularity,
    this.profilePath,
    this.character,
    required this.creditId,
  });

  String get fullPosterImg {
    if (profilePath != null && profilePath != '') {
      return 'https://image.tmdb.org/t/p/w500$profilePath';
    }
    return 'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg';
  }

  factory Cast.fromJson(String str) => Cast.fromMap(json.decode(str));

  factory Cast.fromMap(Map<String, dynamic> json) => Cast(
        id: json['id'] ?? 0,
        name: json['name'] ?? 'Actor',
        originalName: json['original_name'] ?? '',
        popularity: json['popularity']?.toDouble() ?? 0.0,
        profilePath: json['profile_path'],
        character: json['character'] ?? 'Reparto',
        creditId: json['credit_id'] ?? '',
      );
}
