import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/player_bloc.dart';
import '../widgets/album_art_hero.dart';
import '../widgets/player_controls.dart';
import '../widgets/pulse_visualizer.dart';
import '../../../../core/theme/app_colors.dart';

import 'package:palette_generator/palette_generator.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  Color? _dominantColor;
  String? _currentImageUrl;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Initial load if needed, but BlocListener/Builder is better source
  }

  Future<void> _updatePalette(String imageUrl) async {
    if (_currentImageUrl == imageUrl) return;

    setState(() {
      _currentImageUrl = imageUrl;
    });

    try {
      final paletteGenerator = await PaletteGenerator.fromImageProvider(
        CachedNetworkImageProvider(imageUrl),
        maximumColorCount: 20,
      );

      if (mounted) {
        setState(() {
          _dominantColor = paletteGenerator.dominantColor?.color ?? paletteGenerator.vibrantColor?.color;
        });
      }
    } catch (e) {
      // Fallback to default if extraction fails
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: BlocConsumer<PlayerBloc, PlayerState>(
        listener: (context, state) {
          if (state.imageUrl.isNotEmpty) {
            _updatePalette(state.imageUrl);
          }
        },
        builder: (context, state) {
          // Trigger palette update if it hasn't run for this image yet (e.g. initial load)
          if (_currentImageUrl != state.imageUrl && state.imageUrl.isNotEmpty) {
            _updatePalette(state.imageUrl);
          }

          final pulseColor = _dominantColor ?? AppColors.primary;

          return Stack(
            children: [
              // Background Gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      pulseColor.withOpacity(0.6),
                      AppColors.background,
                    ],
                  ),
                ),
              ),

              // Content
              SafeArea(
                child: LayoutBuilder(
                    builder: (context, constraints) {
                      final availableHeight = constraints.maxHeight;
                      final isSmallScreen = availableHeight < 700;

                      return Column(
                        children: [
                          SizedBox(height: isSmallScreen ? 10 : 20),

                          // Album Art Section with Visualizer
                          Expanded(
                            flex: 5,
                            child: Center(
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  PulseVisualizer(
                                    isPlaying: state.status == PlayerStatus.playing,
                                    color: pulseColor,
                                    child: SizedBox(
                                        width: isSmallScreen ? 300 : 360,
                                        height: isSmallScreen ? 300 : 360
                                    ),
                                  ),
                                  AlbumArtHero(imageUrl: state.imageUrl),
                                ],
                              ),
                            ),
                          ),

                          // Title & Artist
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  state.title,
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.white,
                                    fontSize: isSmallScreen ? 24 : 28,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  state.artist,
                                  textAlign: TextAlign.center,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.grey,
                                    fontSize: isSmallScreen ? 16 : 18,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Spacer(),

                          // Controls
                          const PlayerControls(),

                          SizedBox(height: isSmallScreen ? 20 : 40),

                          // Bottom Actions
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 40,
                                vertical: isSmallScreen ? 10 : 20
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.share_rounded, color: AppColors.grey),
                                  onPressed: () {},
                                ),
                                IconButton(
                                  icon: const Icon(Icons.playlist_add_rounded, color: AppColors.grey),
                                  onPressed: () {},
                                ),
                                IconButton(
                                  icon: const Icon(Icons.download_rounded, color: AppColors.grey),
                                  onPressed: () {},
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
