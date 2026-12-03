# CineWave

Aplicación móvil desarrollada en Flutter conectada en tiempo real a la API de The Movie Database (TMDB), como proyecto final de la materia **Programación III** en la **Universidad de Margarita (UNIMAR)**.

## Funcionalidades

- **Inicio:** Carrusel principal con películas en cartelera (`CardSwiper`) y listas horizontales (`MovieSlider`) para *En Cartelera*, *Películas Populares* y *Próximos Estrenos*.
- **Listados y Scroll Infinito:** Pestañas inferiores con `GNav` (*Inicio*, *Populares*, *Estrenos*) y vista de categoría con scroll continuo (`ScrollController`) para cargar más páginas de la API.
- **Detalle de Película:** Pantalla con `SliverAppBar`, sinopsis, fecha de estreno, ID, calificación, reparto principal y reproductor de tráilers de YouTube dentro de la aplicación (`youtube_player_flutter`).
- **Buscador:** Búsqueda en vivo de películas en TMDB mediante `SearchDelegate`.
- **Equipo:** Pantalla informativa con la ficha técnica del proyecto y sus integrantes (`CircleAvatar`).

## Descarga del APK (Android)

- [Descargar CineWave.apk](apk/CineWave.apk)

## Dependencias principales

- `material_ui`
- `provider`
- `http`
- `google_fonts`
- `card_swiper`
- `google_nav_bar`
- `font_awesome_flutter`
- `youtube_player_flutter`
- `flutter_launcher_icons`

## Cómo ejecutar el proyecto

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/RAFAELREYESDEV/proyectofinalP3.git
   cd proyectofinalP3
   ```
2. Instalar dependencias:
   ```bash
   flutter pub get
   ```
3. Ejecutar la aplicación:
   ```bash
   flutter run
   ```

## Integrantes

- **Rafael Reyes** — [@RAFAELREYESDEV](https://github.com/RAFAELREYESDEV)
- **Hamad El Troudi** — [@hamadtm07](https://github.com/hamadtm07)
