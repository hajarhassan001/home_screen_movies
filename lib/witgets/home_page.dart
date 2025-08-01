import 'package:flutter/material.dart';
import 'package:home_screen_movies/witgets/movie_video.dart';
import 'package:home_screen_movies/witgets/new_releases_caed.dart';
import 'package:home_screen_movies/witgets/recommended_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HeroVideoBanner(),
        const SizedBox(height: 8),
        Container(
          height: 246,
          color: Color(0xff282A28),
          child: const NewReleasesList(title: "New Releases"),
        ),
        const SizedBox(height: 16),
        Container(
          height: 246,
          color: Color(0xff282A28),

          child: const RecommendedList(title: "Recommended"),
        ),
      ],
    );
  }
}
