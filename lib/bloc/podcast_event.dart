part of 'podcast_bloc.dart';

abstract class PodcastEvent extends Equatable {
  const PodcastEvent();

  @override
  List<Object> get props => [];
}

class LoadEpisodes extends PodcastEvent {}

class PlayEpisode extends PodcastEvent {
  final Episode episode;

  const PlayEpisode(this.episode);

  @override
  List<Object> get props => [episode];
}

class PauseEpisode extends PodcastEvent {}

class ChangePlaybackSpeed extends PodcastEvent {
  final double speed;

  const ChangePlaybackSpeed(this.speed);

  @override
  List<Object> get props => [speed];
}

class SeekAudio extends PodcastEvent {
  final Duration position;
  final Duration? duration;
  final bool? isPlaying;
  final bool shouldSeek;

  const SeekAudio(
    this.position, {
    this.duration,
    this.isPlaying,
    this.shouldSeek = false,
  });
}
