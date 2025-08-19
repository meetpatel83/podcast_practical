import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled1/ui/screen/player_screen.dart';

import '../../bloc/podcast_bloc.dart';
import '../../core/theme/theme_cubit.dart';
import '../widget/episode_item.dart';

class EpisodeListScreen extends StatelessWidget {
  const EpisodeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff212159),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: const Color(0xff212159),
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: BlocBuilder<ThemeCubit, ThemeState>(
                  builder: (context, state) {
                    return Icon(
                      state.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      color: Colors.white,
                    );
                  },
                ),
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Center(
                    child: Container(
                      height: 175,
                      width: 167,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        image: const DecorationImage(
                          image: AssetImage("assets/images/home_banner.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "The Blockchain Experience",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Media3 Labs LLC",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Welcome to The Blockchain Experience, a podcast hosted by meta-david, where we dive deep into the world of blockchain technology including, web3, NFTs, and decentralized systems. Join us on an exhilarating journey through this transformative digital landscape, exploring the groundbreaking applications, potential disruptions, and fascinating stories that emerge from the blockchain revolution.",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Wed, 11 Jan 2023  9:00 PM",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: 40),
                      Text(
                        "Available Episodes",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 21),
            sliver: BlocBuilder<PodcastBloc, PodcastState>(
              builder: (context, state) {
                if (state.status == PodcastStatus.loading) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (state.status == PodcastStatus.failure) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Text('Failed to load episodes')),
                  );
                } else if (state.episodes.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: Center(child: Text('No episodes available')),
                  );
                }

                return SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final episode = state.episodes[index];
                    return EpisodeItem(
                      episode: episode,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PlayerScreen(episode: episode),
                          ),
                        );
                      },
                    );
                  }, childCount: state.episodes.length),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
