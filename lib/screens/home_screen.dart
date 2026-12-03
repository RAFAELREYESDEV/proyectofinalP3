import 'package:cinewave_app/models/models.dart';
import 'package:cinewave_app/provider/movies_provider.dart';
import 'package:cinewave_app/search/movie_search.dart';
import 'package:cinewave_app/themes/app_themes.dart';
import 'package:cinewave_app/widgets/widgets.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(context);

    return Scaffold(
      backgroundColor: AppThemes.darkBackground,
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: [
            Image.asset(
              'assets/app_icon_foreground.png',
              height: 30,
              width: 30,
            ),
            const SizedBox(width: 8),
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
                children: [
                  TextSpan(
                    text: 'Cine',
                    style: TextStyle(color: AppThemes.textPrimary),
                  ),
                  TextSpan(
                    text: 'Wave',
                    style: TextStyle(color: AppThemes.primary),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Buscar película',
            onPressed: () =>
                showSearch(context: context, delegate: MovieSearch()),
            icon: const Icon(Icons.search),
          ),
          IconButton(
            tooltip: 'Equipo y Ficha',
            onPressed: () => Navigator.pushNamed(context, '/info'),
            icon: const Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
      body: IndexedStack(
        index: _index,
        children: [
          _HomeView(moviesProvider: moviesProvider),
          _MoviesListView(movies: moviesProvider.popularMovies),
          _MoviesListView(movies: moviesProvider.upcomingMovies),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppThemes.cardSurface,
          border: Border(
            top: BorderSide(color: AppThemes.borderGold, width: 1),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: GNav(
          backgroundColor: AppThemes.cardSurface,
          color: AppThemes.textSecondary,
          activeColor: AppThemes.darkBackground,
          tabBackgroundColor: AppThemes.primary,
          gap: 8,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          selectedIndex: _index,
          onTabChange: (value) {
            setState(() {
              _index = value;
            });
          },
          tabs: const [
            GButton(
              icon: Icons.home_rounded,
              text: 'Inicio',
            ),
            GButton(
              icon: Icons.local_fire_department_rounded,
              text: 'Populares',
            ),
            GButton(
              icon: Icons.upcoming_rounded,
              text: 'Estrenos',
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeView extends StatelessWidget {
  final MoviesProvider moviesProvider;

  const _HomeView({
    required this.moviesProvider,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 8),
          CardSwiper(movies: moviesProvider.nowPlayingMovies),
          const SizedBox(height: 10),
          MovieSlider(
            movies: moviesProvider.nowPlayingMovies,
            widgetName: 'En Cartelera',
            categoryKey: 'now_playing',
          ),
          MovieSlider(
            movies: moviesProvider.popularMovies,
            widgetName: 'Películas Populares',
            categoryKey: 'popular',
          ),
          MovieSlider(
            movies: moviesProvider.upcomingMovies,
            widgetName: 'Próximos Estrenos',
            categoryKey: 'upcoming',
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _MoviesListView extends StatelessWidget {
  final List<Movie> movies;

  const _MoviesListView({
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppThemes.primary),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      physics: const BouncingScrollPhysics(),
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
                placeholder: const AssetImage('assets/jar-loading.gif'),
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
    );
  }
}
