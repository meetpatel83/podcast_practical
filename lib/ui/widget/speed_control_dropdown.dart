import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/podcast_bloc.dart';

class SpeedControlDropdown extends StatelessWidget {
  const SpeedControlDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PodcastBloc, PodcastState>(
      builder: (context, state) {
        return DropdownButton<double>(
          value: state.playbackSpeed,
          items: const [
            DropdownMenuItem(value: 0.5, child: Text('0.5x')),
            DropdownMenuItem(value: 0.75, child: Text('0.75x')),
            DropdownMenuItem(value: 1.0, child: Text('1.0x')),
            DropdownMenuItem(value: 1.25, child: Text('1.25x')),
            DropdownMenuItem(value: 1.5, child: Text('1.5x')),
            DropdownMenuItem(value: 2.0, child: Text('2.0x')),
          ],
          onChanged: (speed) {
            if (speed != null) {
              context.read<PodcastBloc>().add(ChangePlaybackSpeed(speed));
            }
          },
          hint: const Text('Playback Speed'),
        );
      },
    );
  }
}
