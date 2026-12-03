import 'dart:convert';

class TrailerResponse {
  int id;
  List<Trailer> trailer;

  TrailerResponse({
    required this.id,
    required this.trailer,
  });

  factory TrailerResponse.fromJson(String str) =>
      TrailerResponse.fromMap(json.decode(str));

  factory TrailerResponse.fromMap(Map<String, dynamic> json) => TrailerResponse(
        id: json['id'] ?? 0,
        trailer: json['results'] == null
            ? []
            : List<Trailer>.from(json['results'].map((x) => Trailer.fromMap(x))),
      );
}

class Trailer {
  String name;
  String key;
  String site;
  String type;
  bool official;
  String id;

  Trailer({
    required this.name,
    required this.key,
    required this.site,
    required this.type,
    required this.official,
    required this.id,
  });

  factory Trailer.fromJson(String str) => Trailer.fromMap(json.decode(str));

  factory Trailer.fromMap(Map<String, dynamic> json) => Trailer(
        name: json['name'] ?? '',
        key: json['key'] ?? '',
        site: json['site'] ?? '',
        type: json['type'] ?? '',
        official: json['official'] ?? false,
        id: json['id'] ?? '',
      );
}
