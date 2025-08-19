import '../model/episode.dart';
import '../sources/local_data_source.dart';

class PodcastRepository {
  final LocalDataSource _localDataSource;

  PodcastRepository(this._localDataSource);

  Future<List<Episode>> getEpisodes() async {
    final episodesJson = await _localDataSource.getEpisodes();
    return episodesJson.map((json) => Episode.fromJson(json)).toList();
  }
}