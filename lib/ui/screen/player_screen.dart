import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/podcast_bloc.dart';
import '../../data/model/episode.dart';

class PlayerScreen extends StatelessWidget {
  final Episode episode;

  const PlayerScreen({super.key, required this.episode});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return WillPopScope(
      onWillPop: () async {
        context.read<PodcastBloc>().add(PauseEpisode());

        return true;
      },
      child: Scaffold(
        backgroundColor: isDarkMode
            ? const Color(0xff121212)
            : const Color(0xff212159),
        appBar: AppBar(
          backgroundColor: isDarkMode ? Colors.black : const Color(0xff212159),
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Podcast Image
              Container(
                margin: const EdgeInsets.all(20),
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CachedNetworkImage(
                    imageUrl: episode.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey[300],
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey[200],
                      child: const Icon(
                        Icons.error_outline,
                        color: Colors.grey,
                        size: 50,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  episode.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: isDarkMode ? Colors.grey : Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  episode.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: isDarkMode ? Colors.grey : Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // BlocBuilder for Player State
              BlocBuilder<PodcastBloc, PodcastState>(
                builder: (context, state) {
                  final isCurrent = state.currentEpisode?.id == episode.id;
                  final isPlaying = state.isPlaying && isCurrent;

                  return Column(
                    children: [
                      // Slider
                      Slider(
                        value: state.position.inSeconds.toDouble(),
                        max: state.duration.inSeconds.toDouble(),
                        activeColor: isDarkMode
                            ? Colors.deepPurpleAccent
                            : Colors.deepPurple,
                        inactiveColor: Colors.grey[600],
                        onChanged: (value) {
                          context.read<PodcastBloc>().add(
                            SeekAudio(
                              Duration(seconds: value.toInt()),
                              shouldSeek: true,
                              duration: state.duration,
                              isPlaying: state.isPlaying,
                            ),
                          );
                        },
                      ),

                      // Duration row + Speed dropdown
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _formatDuration(state.position),
                              style: TextStyle(
                                color: isDarkMode ? Colors.grey : Colors.white,
                              ),
                            ),
                            DropdownButton<double>(
                              value: state.playbackSpeed,
                              dropdownColor: isDarkMode
                                  ? Colors.grey[900]
                                  : Colors.white,
                              style: TextStyle(
                                color: isDarkMode ? Colors.grey : Colors.white,
                              ),
                              items: [0.5, 1.0, 1.5, 2.0]
                                  .map(
                                    (speed) => DropdownMenuItem(
                                      value: speed,
                                      child: Text(
                                        "${speed}x",
                                        style: TextStyle(
                                          color: isDarkMode
                                              ? Colors.grey
                                              : Colors.white,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  context.read<PodcastBloc>().add(
                                    ChangePlaybackSpeed(value),
                                  );
                                }
                              },
                            ),
                            Text(
                              _formatDuration(state.duration),
                              style: TextStyle(
                                color: isDarkMode ? Colors.grey : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Music Control Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.skip_previous,
                              size: 40,
                              color: isDarkMode ? Colors.grey : Colors.white,
                            ),
                            onPressed: () {
                              // Previous episode logic
                            },
                          ),
                          IconButton(
                            icon: Icon(
                              isPlaying
                                  ? Icons.pause_circle
                                  : Icons.play_circle,
                              size: 60,
                              color: isDarkMode
                                  ? Colors.deepPurpleAccent
                                  : Colors.deepPurple,
                            ),
                            onPressed: () {
                              if (isPlaying) {
                                context.read<PodcastBloc>().add(PauseEpisode());
                              } else {
                                context.read<PodcastBloc>().add(
                                  PlayEpisode(episode),
                                );
                              }
                            },
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.skip_next,
                              size: 40,
                              color: isDarkMode ? Colors.grey : Colors.white,
                            ),
                            onPressed: () {
                              // Next episode logic
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Music Title Card
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Card(
                          color: isDarkMode ? Colors.grey[900] : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                // Circular avatar image
                                CircleAvatar(
                                  radius: 24,
                                  backgroundImage: NetworkImage(
                                    episode.imageUrl,
                                  ),
                                  backgroundColor: isDarkMode
                                      ? Colors.grey[800]
                                      : Colors.grey[300],
                                  child: episode.imageUrl.isEmpty
                                      ? Icon(
                                          Icons.audiotrack,
                                          color: isDarkMode
                                              ? Colors.grey[400]
                                              : Colors.grey,
                                        )
                                      : null,
                                ),
                                const SizedBox(width: 12),
                                // Title and subtitle
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        episode.title,
                                        style: TextStyle(
                                          color:
                                              theme
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.color ??
                                              Colors.white,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        episode.description,
                                        style: TextStyle(
                                          color:
                                              theme
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.color ??
                                              Colors.white70,
                                          fontSize: 12,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // Play button
                                IconButton(
                                  icon: Icon(
                                    Icons.play_circle_filled,
                                    color:
                                        theme.iconTheme.color ?? Colors.white,
                                    size: 32,
                                  ),
                                  onPressed: () {},
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }
}
