import 'package:cinewave_app/models/models.dart';
import 'package:cinewave_app/provider/movies_provider.dart';
import 'package:cinewave_app/themes/app_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Movie movieModal = ModalRoute.of(context)!.settings.arguments as Movie;

    return Scaffold(
      backgroundColor: AppThemes.darkBackground,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _CustomAppBar(movie: movieModal),
          SliverList(
            delegate: SliverChildListDelegate([
              _PosterTitle(movie: movieModal),
              _Overview(movie: movieModal),
              _Casting(movie: movieModal),
            ]),
          ),
        ],
      ),
    );
  }
}

class _Casting extends StatelessWidget {
  final Movie movie;

  const _Casting({
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context, listen: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 14, 20, 0),
          child: Text(
            'Reparto',
            style: TextStyle(
              color: AppThemes.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        FutureBuilder(
          future: moviesProvider.getMovieCast(movie.id),
          builder: (BuildContext context, AsyncSnapshot<List<Cast>> snapshot) {
            if (!snapshot.hasData) {
              return const SizedBox(
                height: 240,
                child: Center(
                  child: CircularProgressIndicator(color: AppThemes.primary),
                ),
              );
            }

            return Container(
              margin: const EdgeInsets.all(20),
              height: 240,
              width: double.infinity,
              child: ListView.builder(
                itemCount: snapshot.data!.length,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  final actor = snapshot.data![index];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    width: 110,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppThemes.borderGold),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: FadeInImage(
                              placeholder:
                                  const AssetImage('assets/jar-loading.gif'),
                              image: NetworkImage(actor.fullPosterImg),
                              width: 110,
                              height: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          actor.character ?? 'Reparto',
                          style: const TextStyle(
                            color: AppThemes.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                        Text(
                          actor.name,
                          style: const TextStyle(
                            color: AppThemes.textSecondary,
                            fontSize: 11,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Overview extends StatelessWidget {
  final Movie movie;

  const _Overview({
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppThemes.cardSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppThemes.borderGold),
      ),
      child: Text(
        movie.overview,
        style: const TextStyle(color: AppThemes.textPrimary, height: 1.4),
        textAlign: TextAlign.justify,
      ),
    );
  }
}

class _PosterTitle extends StatelessWidget {
  final Movie movie;

  const _PosterTitle({
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context, listen: false);

    return Container(
      margin: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppThemes.primary, width: 1.5),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: FadeInImage(
                placeholder: const AssetImage('assets/jar-loading.gif'),
                image: NetworkImage(movie.fullPosterImg),
                fit: BoxFit.cover,
                width: 140,
                height: 210,
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  style: const TextStyle(
                    color: AppThemes.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  movie.originalTitle,
                  style: const TextStyle(color: AppThemes.textSecondary),
                ),
                const SizedBox(height: 6),
                Text(
                  'ID: #${movie.id} • ${movie.releaseDate ?? 'Sin fecha'}',
                  style: const TextStyle(
                    color: AppThemes.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star_rounded, color: AppThemes.primary),
                    const SizedBox(width: 5),
                    Text(
                      '${movie.voteAverage.toStringAsFixed(1)}/10',
                      style: const TextStyle(
                        color: AppThemes.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                FutureBuilder(
                  future: moviesProvider.getMovieTrailer(movie.id),
                  builder: (
                    BuildContext context,
                    AsyncSnapshot<List<Trailer>> snapshot,
                  ) {
                    if (!snapshot.hasData) {
                      return const CircularProgressIndicator(
                        color: AppThemes.primary,
                      );
                    }

                    if (snapshot.data!.isEmpty) {
                      return const FilledButton(
                        onPressed: null,
                        child: Text('Video no disponible'),
                      );
                    }

                    return FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppThemes.primary,
                        foregroundColor: AppThemes.darkBackground,
                      ),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text(
                        'Ver trailer',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/trailer',
                          arguments: snapshot.data!.last.key,
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomAppBar extends StatelessWidget {
  final Movie movie;

  const _CustomAppBar({
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppThemes.darkBackground,
      expandedHeight: 190,
      pinned: true,
      iconTheme: const IconThemeData(color: AppThemes.primary),
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.all(0),
        title: Container(
          color: Colors.black45,
          width: double.infinity,
          alignment: Alignment.bottomCenter,
          child: Container(
            padding: const EdgeInsets.all(8),
            child: Text(
              movie.title,
              style: const TextStyle(
                color: AppThemes.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        centerTitle: true,
        background: FadeInImage(
          placeholder: const AssetImage('assets/jar-loading.gif'),
          image: NetworkImage(movie.fullBackdropImg),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
