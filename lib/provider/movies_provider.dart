import 'package:cinewave_app/models/models.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

class MoviesProvider extends ChangeNotifier {
  final String _apiKey = '15d2ea6d0dc1d476efbca3eba2b9bbfb';
  final String _baseUrl = 'api.themoviedb.org';
  final String _language = 'es-VE';

  List<Movie> nowPlayingMovies = [];
  List<Movie> popularMovies = [];
  List<Movie> upcomingMovies = [];

  Map<int, List<Cast>> movieCast = {};
  Map<int, List<Trailer>> movieTrailer = {};

  int _nowPlayingPage = 0;
  int _popularPage = 0;
  int _upcomingPage = 0;

  MoviesProvider() {
    print('MoviesProvider se esta inicializando');
    getNowPlayingMovies();
    getPopularMovies();
    getUpcomingMovies();
  }

  Future<String> _getJsonData(String endpoint, [int page = 1]) async {
    var url = Uri.https(_baseUrl, endpoint, {
      'api_key': _apiKey,
      'language': _language,
      'page': '$page',
    });

    final response = await http.get(url);
    if (response.statusCode != 200) {
      return '';
    }
    return response.body;
  }

  void getNowPlayingMovies() async {
    _nowPlayingPage++;
    print('getNowPlayingMovies se esta ejecutando');
    final jsonData = await _getJsonData('/3/movie/now_playing', _nowPlayingPage);
    if (jsonData == '') return;

    final nowPlayingResponse = NowPlayingResponse.fromJson(jsonData);
    nowPlayingMovies = [...nowPlayingMovies, ...nowPlayingResponse.movies];
    notifyListeners();
  }

  void getPopularMovies() async {
    _popularPage++;
    print('getPopularMovies se esta ejecutando');
    final jsonData = await _getJsonData('/3/movie/popular', _popularPage);
    if (jsonData == '') return;

    final popularResponse = PopularResponse.fromJson(jsonData);
    popularMovies = [...popularMovies, ...popularResponse.movies];
    notifyListeners();
  }

  void getUpcomingMovies() async {
    _upcomingPage++;
    print('getUpcomingMovies se esta ejecutando');
    final jsonData = await _getJsonData('/3/movie/upcoming', _upcomingPage);
    if (jsonData == '') return;

    final upcomingResponse = NowPlayingResponse.fromJson(jsonData);
    upcomingMovies = [...upcomingMovies, ...upcomingResponse.movies];
    notifyListeners();
  }

  List<Movie> getMoviesByCategory(String category) {
    if (category == 'now_playing') {
      return nowPlayingMovies;
    } else if (category == 'popular') {
      return popularMovies;
    } else if (category == 'upcoming') {
      return upcomingMovies;
    } else {
      return popularMovies;
    }
  }

  void loadNextPage(String category) {
    if (category == 'now_playing') {
      getNowPlayingMovies();
    } else if (category == 'popular') {
      getPopularMovies();
    } else if (category == 'upcoming') {
      getUpcomingMovies();
    }
  }

  Future<List<Cast>> getMovieCast(int movieId) async {
    if (movieCast.containsKey(movieId)) return movieCast[movieId]!;

    final jsonData = await _getJsonData('/3/movie/$movieId/credits');
    if (jsonData == '') return [];

    final creditsResponse = CreditsResponse.fromJson(jsonData);
    movieCast[movieId] = creditsResponse.cast;
    return creditsResponse.cast;
  }

  Future<List<Movie>> searchMovies(String query) async {
    if (query == '') return [];

    var url = Uri.https(_baseUrl, '/3/search/movie', {
      'api_key': _apiKey,
      'language': _language,
      'query': query,
    });

    final response = await http.get(url);
    if (response.statusCode != 200) return [];

    final searchResponse = SearchResponse.fromJson(response.body);
    return searchResponse.results;
  }

  Future<List<Trailer>> getMovieTrailer(int movieId) async {
    if (movieTrailer.containsKey(movieId)) return movieTrailer[movieId]!;

    final jsonData = await _getJsonData('/3/movie/$movieId/videos');
    if (jsonData == '') return [];

    final trailerResponse = TrailerResponse.fromJson(jsonData);
    movieTrailer[movieId] = trailerResponse.trailer;
    return trailerResponse.trailer;
  }
}
