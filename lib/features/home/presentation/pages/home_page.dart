import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../player/presentation/bloc/player_bloc.dart';
import '../../../player/presentation/pages/player_page.dart';
import '../bloc/home_bloc.dart';
import '../widgets/album_card.dart';
import '../widgets/genre_selector.dart';
import '../widgets/section_header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A1F35),
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {
              if (state.status == HomeStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              }

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Discover',
                            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.white,
                                ),
                          ),
                          const CircleAvatar(
                            radius: 20,
                            backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const GenreSelector(),
                    const SizedBox(height: 30),
                    
                    // Fresh Drops
                    SectionHeader(title: 'Fresh Drops', onSeeAll: () {}),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.freshDrops.length,
                        itemBuilder: (context, index) {
                          final item = state.freshDrops[index];
                          return AlbumCard(
                            title: item.title,
                            artist: item.artist,
                            imageUrl: item.imageUrl,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BlocProvider(
                                    create: (context) => PlayerBloc()
                                      ..add(LoadTrack(
                                        title: item.title,
                                        artist: item.artist,
                                        imageUrl: item.imageUrl,
                                        previewUrl: item.previewUrl,
                                      )),
                                    child: const PlayerPage(),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Top Picks
                    SectionHeader(title: 'Top Picks', onSeeAll: () {}),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: state.topPicks.length,
                        itemBuilder: (context, index) {
                          final item = state.topPicks[index];
                          return AlbumCard(
                            title: item.title,
                            artist: item.artist,
                            imageUrl: item.imageUrl,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BlocProvider(
                                    create: (context) => PlayerBloc()
                                      ..add(LoadTrack(
                                        title: item.title,
                                        artist: item.artist,
                                        imageUrl: item.imageUrl,
                                        previewUrl: item.previewUrl,
                                      )),
                                    child: const PlayerPage(),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Hidden Gems
                    SectionHeader(title: 'Hidden Gems', onSeeAll: () {}),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.hiddenGems.length,
                      itemBuilder: (context, index) {
                        final item = state.hiddenGems[index];
                        return AlbumCard(
                          title: item.title,
                          artist: item.artist,
                          imageUrl: item.imageUrl,
                          isHorizontal: true,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider(
                                  create: (context) => PlayerBloc()
                                    ..add(LoadTrack(
                                      title: item.title,
                                      artist: item.artist,
                                      imageUrl: item.imageUrl,
                                      previewUrl: item.previewUrl,
                                    )),
                                  child: const PlayerPage(),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 100), // Bottom padding for player
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
