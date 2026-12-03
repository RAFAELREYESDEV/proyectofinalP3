import 'package:card_swiper/card_swiper.dart';
import 'package:cinewave_app/models/models.dart';
import 'package:cinewave_app/themes/app_themes.dart';
import 'package:material_ui/material_ui.dart';

class CardSwiper extends StatelessWidget {
  final List<Movie> movies;

  const CardSwiper({
    super.key,
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    if (movies.isEmpty) {
      return const SizedBox(
        width: double.infinity,
        height: 350,
        child: Center(
          child: CircularProgressIndicator(color: AppThemes.primary),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 360,
      child: Swiper(
        itemCount: movies.length,
        layout: SwiperLayout.STACK,
        itemHeight: 330,
        itemWidth: size.width > 550 ? 240.0 : size.width * 0.58,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              print('Has pulsado esta peli');
              Navigator.pushNamed(context, '/details', arguments: movies[index]);
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppThemes.primary, width: 1.5),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: FadeInImage(
                  placeholder: const AssetImage('assets/jar-loading.gif'),
                  image: NetworkImage(movies[index].fullPosterImg),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
