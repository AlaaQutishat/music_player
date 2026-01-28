import 'dart:convert';
import '../../../../core/network/api_client.dart';
import '../models/track_model.dart';

abstract class MusicRemoteDataSource {
  Future<List<TrackModel>> searchMusic(String query);
}

class MusicRemoteDataSourceImpl implements MusicRemoteDataSource {
  final ApiClient _apiClient;

  MusicRemoteDataSourceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<List<TrackModel>> searchMusic(String query) async {
    final response = await _apiClient.get(
      'https://itunes.apple.com/search',
      queryParameters: {
        'term': query,
        'media': 'music',
        'entity': 'song',
        'limit': 20,
      },
    );

    if (response.statusCode == 200) {
      var data = response.data;
      if (data is String) {
        data = jsonDecode(data);
      }

      final results = data['results'] as List;
      return results.map((item) => TrackModel.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load music');
    }
  }
}
