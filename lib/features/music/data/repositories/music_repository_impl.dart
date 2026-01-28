import '../../domain/entities/track.dart';
import '../../domain/repositories/music_repository.dart';
import '../datasources/music_remote_data_source.dart';

class MusicRepositoryImpl implements MusicRepository {
  final MusicRemoteDataSource _remoteDataSource;

  MusicRepositoryImpl({required MusicRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  @override
  Future<List<Track>> searchMusic(String query) async {
    try {
      final models = await _remoteDataSource.searchMusic(query);
      return models;
    } catch (e) {
      print('Repository Error: $e');
      return [];
    }
  }
}
