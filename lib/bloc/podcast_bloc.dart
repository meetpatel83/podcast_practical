import 'dart:async';
import 'package:audio_session/audio_session.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';

import '../data/model/episode.dart';
import '../data/repository/podcast_repo.dart';

part 'podcast_event.dart';
part 'podcast_state.dart';

class PodcastBloc extends Bloc<PodcastEvent, PodcastState> {
  final PodcastRepository _podcastRepository;
  late AudioPlayer _audioPlayer;

  PodcastBloc({required PodcastRepository podcastRepository})
      : _podcastRepository = podcastRepository,
        super(const PodcastState()) {
    _initAudioPlayer();
    on<LoadEpisodes>(_onLoadEpisodes);
    on<PlayEpisode>(_onPlayEpisode);
    on<PauseEpisode>(_onPauseEpisode);
    on<ChangePlaybackSpeed>(_onChangePlaybackSpeed);
    on<SeekAudio>(_onSeekAudio);
  }

  Future<void> _initAudioPlayer() async {
    _audioPlayer = AudioPlayer();

    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());

    _audioPlayer.positionStream.listen((position) {
      add(SeekAudio(position,
        duration: state.duration,
        isPlaying: state.isPlaying,
      ));
    });

    _audioPlayer.durationStream.listen((duration) {
      if (duration != null) {
        add(SeekAudio(state.position,
          duration: duration,
          isPlaying: state.isPlaying,
        ));
      }
    });

    _audioPlayer.playerStateStream.listen((playerState) {
      add(SeekAudio(state.position,
        duration: state.duration,
        isPlaying: playerState.playing,
      ));
    });
  }

  Future<void> _onLoadEpisodes(
      LoadEpisodes event,
      Emitter<PodcastState> emit,
      ) async {
    emit(state.copyWith(status: PodcastStatus.loading));
    try {
      final episodes = await _podcastRepository.getEpisodes();
      emit(state.copyWith(
        status: PodcastStatus.success,
        episodes: episodes,
      ));
    } catch (e) {
      emit(state.copyWith(status: PodcastStatus.failure));
    }
  }

  Future<void> _onPlayEpisode(
      PlayEpisode event,
      Emitter<PodcastState> emit,
      ) async {
    if (state.currentEpisode?.id != event.episode.id) {
      // New episode to play
      await _audioPlayer.setUrl(event.episode.audioUrl);
      await _audioPlayer.setSpeed(state.playbackSpeed);
      await _audioPlayer.play();

      emit(state.copyWith(
        currentEpisode: event.episode,
        isPlaying: true,
        duration: event.episode.duration,
      ));
    } else {
      // Resume current episode
      await _audioPlayer.play();
      emit(state.copyWith(isPlaying: true));
    }
  }

  Future<void> _onPauseEpisode(
      PauseEpisode event,
      Emitter<PodcastState> emit,
      ) async {
    await _audioPlayer.pause();
    emit(state.copyWith(isPlaying: false));
  }

  Future<void> _onChangePlaybackSpeed(
      ChangePlaybackSpeed event,
      Emitter<PodcastState> emit,
      ) async {
    await _audioPlayer.setSpeed(event.speed);
    emit(state.copyWith(playbackSpeed: event.speed));
  }

  Future<void> _onSeekAudio(
      SeekAudio event,
      Emitter<PodcastState> emit,
      ) async {
    if (event.shouldSeek) {
      await _audioPlayer.seek(event.position);
    }

    emit(state.copyWith(
      position: event.position,
      duration: event.duration ?? state.duration,
      isPlaying: event.isPlaying ?? state.isPlaying,
    ));
  }

  @override
  Future<void> close() {
    _audioPlayer.dispose();
    return super.close();
  }
}