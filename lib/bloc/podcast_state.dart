part of 'podcast_bloc.dart';

enum PodcastStatus { initial, loading, success, failure }

class PodcastState extends Equatable {
  final PodcastStatus status;
  final List<Episode> episodes;
  final Episode? currentEpisode;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final double playbackSpeed;

  const PodcastState({
    this.status = PodcastStatus.initial,
    this.episodes = const [],
    this.currentEpisode,
    this.isPlaying = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.playbackSpeed = 1.0,
  });

  PodcastState copyWith({
    PodcastStatus? status,
    List<Episode>? episodes,
    Episode? currentEpisode,
    bool? isPlaying,
    Duration? position,
    Duration? duration,
    double? playbackSpeed,
  }) {
    return PodcastState(
      status: status ?? this.status,
      episodes: episodes ?? this.episodes,
      currentEpisode: currentEpisode ?? this.currentEpisode,
      isPlaying: isPlaying ?? this.isPlaying,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
    );
  }

  @override
  List<Object?> get props => [
    status,
    episodes,
    currentEpisode,
    isPlaying,
    position,
    duration,
    playbackSpeed,
  ];
}