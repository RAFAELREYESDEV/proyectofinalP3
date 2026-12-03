import 'package:cinewave_app/themes/app_themes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TrailerScreen extends StatefulWidget {
  const TrailerScreen({super.key});

  @override
  State<TrailerScreen> createState() => _TrailerScreenState();
}

class _TrailerScreenState extends State<TrailerScreen> {
  late final YoutubePlayerController _controller;
  bool _isLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isLoaded) return;
    final String videoId = ModalRoute.of(context)!.settings.arguments as String;
    _controller = YoutubePlayerController.fromVideoId(
      videoId: videoId,
      autoPlay: true,
    );
    _isLoaded = true;
  }

  @override
  void dispose() {
    if (_isLoaded) {
      _controller.close();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppThemes.darkBackground,
      appBar: AppBar(
        title: const Text('Tráiler Oficial'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: YoutubePlayer(
            controller: _controller,
          ),
        ),
      ),
    );
  }
}
