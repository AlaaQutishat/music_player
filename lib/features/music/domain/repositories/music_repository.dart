import '../entities/track.dart';

abstract class MusicRepository {
  Future<List<Track>> searchMusic(String query);
}
