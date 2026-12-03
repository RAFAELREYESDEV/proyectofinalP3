import 'package:cinewave_app/themes/app_themes.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.darkBackground,
      appBar: AppBar(
        title: const Text('Equipo & Ficha Técnica'),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppThemes.cardSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppThemes.primary, width: 1.5),
              ),
              child: Column(
                children: [
                  Image.asset(
                    'assets/app_icon_foreground.png',
                    height: 76,
                    width: 76,
                  ),
                  const SizedBox(height: 10),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 26,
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
                  const SizedBox(height: 4),
                  const Text(
                    'TU UNIVERSO CINEMATOGRÁFICO',
                    style: TextStyle(
                      color: AppThemes.secondary,
                      fontSize: 11,
                      letterSpacing: 1.6,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Aplicación móvil en Flutter conectada a la API de The Movie DB (TMDB) para el proyecto final de Programación III.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppThemes.textSecondary,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Desarrolladores',
              style: TextStyle(
                color: AppThemes.primary,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            // Tarjeta de Rafael Reyes
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppThemes.cardSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppThemes.borderGold),
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppThemes.primary,
                    child: CircleAvatar(
                      radius: 27,
                      backgroundColor: AppThemes.darkBackground,
                      child: Text(
                        'RR',
                        style: TextStyle(
                          color: AppThemes.primary,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rafael Reyes',
                          style: TextStyle(
                            color: AppThemes.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Ingeniería de Sistemas • UNIMAR',
                          style: TextStyle(
                            color: AppThemes.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Rutas, Provider y Consumo de API TMDB',
                          style: TextStyle(
                            color: AppThemes.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            FaIcon(
                              FontAwesomeIcons.github,
                              color: AppThemes.textSecondary,
                              size: 12,
                            ),
                            SizedBox(width: 6),
                            Text(
                              '@RAFAELREYESDEV',
                              style: TextStyle(
                                color: AppThemes.secondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Tarjeta de Hamad El Troudi
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppThemes.cardSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppThemes.borderGold),
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppThemes.primary,
                    child: CircleAvatar(
                      radius: 27,
                      backgroundColor: AppThemes.darkBackground,
                      child: Text(
                        'HE',
                        style: TextStyle(
                          color: AppThemes.primary,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hamad El Troudi',
                          style: TextStyle(
                            color: AppThemes.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Ingeniería de Sistemas • UNIMAR',
                          style: TextStyle(
                            color: AppThemes.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Identidad Visual CineWave, Diseño y Widgets',
                          style: TextStyle(
                            color: AppThemes.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            FaIcon(
                              FontAwesomeIcons.github,
                              color: AppThemes.textSecondary,
                              size: 12,
                            ),
                            SizedBox(width: 6),
                            Text(
                              '@hamadtm07',
                              style: TextStyle(
                                color: AppThemes.secondary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Información Académica',
              style: TextStyle(
                color: AppThemes.primary,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppThemes.cardSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppThemes.borderGold),
              ),
              child: const Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.school_rounded, color: AppThemes.primary, size: 18),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Universidad',
                              style: TextStyle(
                                color: AppThemes.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              'Universidad de Margarita (UNIMAR)',
                              style: TextStyle(
                                color: AppThemes.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(color: AppThemes.borderGold, height: 22),
                  Row(
                    children: [
                      Icon(Icons.code_rounded, color: AppThemes.primary, size: 18),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Asignatura',
                              style: TextStyle(
                                color: AppThemes.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              'Programación III (V-01)',
                              style: TextStyle(
                                color: AppThemes.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(color: AppThemes.borderGold, height: 22),
                  Row(
                    children: [
                      Icon(
                        Icons.person_outline_rounded,
                        color: AppThemes.primary,
                        size: 18,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Docente',
                              style: TextStyle(
                                color: AppThemes.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              'Ing. Héctor Luna Huizzi',
                              style: TextStyle(
                                color: AppThemes.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(color: AppThemes.borderGold, height: 22),
                  Row(
                    children: [
                      Icon(
                        Icons.movie_filter_outlined,
                        color: AppThemes.primary,
                        size: 18,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Fuente de Datos',
                              style: TextStyle(
                                color: AppThemes.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                            Text(
                              'The Movie DB (api.themoviedb.org/3)',
                              style: TextStyle(
                                color: AppThemes.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
