import 'package:cinewave_app/provider/movies_provider.dart';
import 'package:cinewave_app/themes/app_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final ScrollController scrollController = ScrollController();
  bool _isLoading = false;
  String _category = 'popular';

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if ((scrollController.position.pixels + 300) >=
          scrollController.position.maxScrollExtent) {
        _loadMore();
      }
    });
  }

  void _loadMore() async {
    if (_isLoading) return;
    _isLoading = true;
    print('Cargando mas peliculas en CategoryScreen');
    final moviesProvider = Provider.of<MoviesProvider>(context, listen: false);
    moviesProvider.loadNextPage(_category);
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    final title = args['title'] ?? 'Películas';
    _category = args['category'] ?? 'popular';

    final moviesProvider = Provider.of<MoviesProvider>(context);
    final movies = moviesProvider.getMoviesByCategory(_category);

    return Scaffold(
      backgroundColor: AppThemes.darkBackground,
      appBar: AppBar(
        title: Text(title),
      ),
      body: movies.isEmpty
          ? const Center(
              child: CircularProgressIndicator(color: AppThemes.primary),
            )
          : ListView.builder(
              controller: scrollController,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: movies.length,
              itemBuilder: (BuildContext context, int index) {
                final movie = movies[index];
                return Card(
                  color: AppThemes.cardSurface,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppThemes.borderGold),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: FadeInImage(
                        placeholder:
                            const AssetImage('assets/jar-loading.gif'),
                        image: NetworkImage(movie.fullPosterImg),
                        width: 55,
                        height: 85,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      movie.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppThemes.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          '★ ${movie.voteAverage.toStringAsFixed(1)}/10 • ID #${movie.id}',
                          style: const TextStyle(
                            color: AppThemes.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          movie.overview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppThemes.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: AppThemes.primary,
                      size: 16,
                    ),
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/details',
                      arguments: movie,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
