import 'package:cinewave_app/models/models.dart';
import 'package:cinewave_app/themes/app_themes.dart';
import 'package:material_ui/material_ui.dart';

class MovieSlider extends StatelessWidget {
  final List<Movie> movies;
  final String widgetName;
  final String categoryKey;

  const MovieSlider({
    super.key,
    required this.movies,
    required this.widgetName,
    required this.categoryKey,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 295,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widgetName,
                  style: const TextStyle(
                    color: AppThemes.textPrimary,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/category',
                      arguments: {
                        'title': widgetName,
                        'category': categoryKey,
                      },
                    );
                  },
                  child: const Text(
                    'Ver más >',
                    style: TextStyle(
                      color: AppThemes.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: movies.isEmpty
                ? const Center(
                    child: CircularProgressIndicator(color: AppThemes.primary),
                  )
                : ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: movies.length,
                    itemBuilder: (BuildContext context, int index) {
                      final movie = movies[index];
                      return Container(
                        width: 132,
                        margin: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () {
                                print('Has pulsado una peli del slider');
                                Navigator.pushNamed(
                                  context,
                                  '/details',
                                  arguments: movie,
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: AppThemes.borderGold,
                                    width: 1,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: FadeInImage(
                                    placeholder:
                                        const AssetImage('assets/jar-loading.gif'),
                                    image: NetworkImage(movie.fullPosterImg),
                                    width: 130,
                                    height: 175,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              movie.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppThemes.textPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
