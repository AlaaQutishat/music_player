import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/network/api_client.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'features/music/data/datasources/music_remote_data_source.dart';
import 'features/music/data/repositories/music_repository_impl.dart';
import 'features/music/domain/repositories/music_repository.dart';

void main() {
  runApp(const MusicPlayerApp());
}

class MusicPlayerApp extends StatelessWidget {
  const MusicPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ApiClient>(
          create: (context) => ApiClient(),
        ),
        RepositoryProvider<MusicRemoteDataSource>(
          create: (context) => MusicRemoteDataSourceImpl(
            apiClient: context.read<ApiClient>(),
          ),
        ),
        RepositoryProvider<MusicRepository>(
          create: (context) => MusicRepositoryImpl(
            remoteDataSource: context.read<MusicRemoteDataSource>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Music Player',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: BlocProvider(
          create: (context) => HomeBloc(
            musicRepository: context.read<MusicRepository>(),
          )..add(LoadHomeContent()),
          child: const HomePage(),
        ),
      ),
    );
  }
}
