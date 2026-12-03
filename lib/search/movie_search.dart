import 'package:cinewave_app/models/models.dart';
import 'package:cinewave_app/provider/movies_provider.dart';
import 'package:cinewave_app/themes/app_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MovieSearch extends SearchDelegate {
  @override
  String? get searchFieldLabel => 'Buscar una peli';

  @override
  TextStyle? get searchFieldStyle =>
      const TextStyle(color: AppThemes.textPrimary);

  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: const AppBarThemeData(
        backgroundColor: AppThemes.darkBackground,
        iconTheme: IconThemeData(color: AppThemes.primary),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () => query = '',
        icon: const Icon(Icons.clear_rounded, color: AppThemes.primary),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => Navigator.pop(context),
      icon: const Icon(Icons.arrow_back, color: AppThemes.primary),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return _emptyContainer();
    }

    final moviesProvider = Provider.of<MoviesProvider>(context, listen: false);

    return Container(
      color: AppThemes.darkBackground,
      child: FutureBuilder(
        future: moviesProvider.searchMovies(query),
        builder: (BuildContext context, AsyncSnapshot<List<Movie>> snapshot) {
          if (!snapshot.hasData) return _emptyContainer();
          final movies = snapshot.data!;

          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: FadeInImage(
                    placeholder: const AssetImage('assets/jar-loading.gif'),
                    image: NetworkImage(movies[index].fullPosterImg),
                    width: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  movies[index].title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppThemes.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  movies[index].overview,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppThemes.textSecondary),
                ),
                onTap: () => Navigator.pushNamed(
                  context,
                  '/details',
                  arguments: movies[index],
                ),
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return _emptyContainer();
    }

    final moviesProvider = Provider.of<MoviesProvider>(context, listen: false);

    return Container(
      color: AppThemes.darkBackground,
      child: FutureBuilder(
        future: moviesProvider.searchMovies(query),
        builder: (BuildContext context, AsyncSnapshot<List<Movie>> snapshot) {
          if (!snapshot.hasData) return _emptyContainer();
          final movies = snapshot.data!.take(5).toList();

          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                title: Text(
                  movies[index].title,
                  style: const TextStyle(color: AppThemes.textPrimary),
                ),
                leading: const Icon(
                  Icons.arrow_outward_rounded,
                  color: AppThemes.primary,
                ),
                onTap: () {
                  query = movies[index].title;
                  showResults(context);
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _emptyContainer() {
    return Container(
      color: AppThemes.darkBackground,
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.movie_creation_outlined,
              size: 140,
              color: AppThemes.primary,
            ),
            SizedBox(height: 10),
            Text(
              'Busca una peli',
              style: TextStyle(color: AppThemes.textPrimary, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
